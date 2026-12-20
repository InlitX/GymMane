#version 460 core
#include <flutter/runtime_effect.glsl>

precision highp float;

uniform vec2 uSize;
uniform float uAngle;
uniform float uTilt;
uniform float uTime;
uniform float uLocked;
uniform float uLight;
uniform vec3 uInk;
uniform float uSpan;
uniform float uZoom;
uniform sampler2D uFrontSurface;
uniform sampler2D uFrontColor;
uniform sampler2D uFrontBeauty;
uniform sampler2D uBackSurface;
uniform sampler2D uBackColor;
uniform sampler2D uBackBeauty;
uniform sampler2D uFrontNormal;
uniform sampler2D uBackNormal;
uniform sampler2D uText;

out vec4 fragColor;

#define SPAN uSpan
const float ZLO = -0.32;
const float ZHI = 0.40;
const float SDF_RANGE = 0.12;
const float TEXT_SPAN = 0.72;
const float VIEW = 0.30;

float mapFlip = 0.0;
float textFlip = 0.0;

vec2 flipped(vec2 uv) {
  return vec2(uv.x, mix(uv.y, 1.0 - uv.y, mapFlip));
}

#define sampleAt(s, uv) texture(s, flipped(uv))

vec2 frontUv(vec2 xy) {
  return vec2(0.5 + xy.x / SPAN, 0.5 - xy.y / SPAN);
}

vec2 backUv(vec2 xy) {
  return vec2(0.5 - xy.x / SPAN, 0.5 - xy.y / SPAN);
}

vec2 panel(vec2 uv, float col, float row) {
  return vec2((clamp(uv.x, 0.003, 0.997) + col) / 2.0, (clamp(uv.y, 0.003, 0.997) + row) / 2.0);
}

vec2 normalUv(vec2 uv) {
  return vec2(clamp(uv.x, 0.003, 0.997) * 0.5, clamp(uv.y, 0.003, 0.997));
}

vec2 frontTap(vec2 uv) {
  vec2 a = normalUv(uv);
  return vec2(sampleAt(uFrontNormal, a).r, sampleAt(uFrontNormal, a + vec2(0.5, 0.0)).r);
}

vec2 backTap(vec2 uv) {
  vec2 a = normalUv(uv);
  return vec2(sampleAt(uBackNormal, a).r, sampleAt(uBackNormal, a + vec2(0.5, 0.0)).r);
}

vec2 frontNormal(vec2 uv, float texel) {
  vec2 o = vec2(texel, texel * 0.4);
  return 0.25 * (frontTap(uv + o) + frontTap(uv - o)
               + frontTap(uv + vec2(-o.y, o.x)) + frontTap(uv - vec2(-o.y, o.x)));
}

vec2 backNormal(vec2 uv, float texel) {
  vec2 o = vec2(texel, texel * 0.4);
  return 0.25 * (backTap(uv + o) + backTap(uv - o)
               + backTap(uv + vec2(-o.y, o.x)) + backTap(uv - vec2(-o.y, o.x)));
}

float frontPanel(vec2 xy, float col, float row) {
  return sampleAt(uFrontSurface, panel(frontUv(xy), col, row)).r;
}

float backPanel(vec2 xy, float col, float row) {
  return sampleAt(uBackSurface, panel(backUv(xy), col, row)).r;
}

float wide(vec4 c) {
  return c.r * (65280.0 / 65535.0) + c.g * (255.0 / 65535.0);
}

float edgeDist(vec2 xy) {
  return (wide(sampleAt(uFrontSurface, panel(frontUv(xy), 0.0, 1.0))) - 0.5) * 2.0 * SDF_RANGE;
}

float topAt(vec2 xy) {
  return mix(ZLO, ZHI, wide(sampleAt(uFrontSurface, panel(frontUv(xy), 0.0, 0.0))));
}

float bottomOf(vec2 xy, float top) {
  return min(-mix(ZLO, ZHI, wide(sampleAt(uBackSurface, panel(backUv(xy), 0.0, 0.0)))), top - 0.035);
}

float bottomAt(vec2 xy) {
  return bottomOf(xy, topAt(xy));
}

float depthIn(vec3 p, inout float full) {
  vec2 q = abs(p.xy) - vec2(SPAN * 0.5 - 0.01);
  if (max(q.x, q.y) > 0.0) {
    full = -1.0;
    return -0.05;
  }
  float ed = edgeDist(p.xy);
  if (ed > 0.0) {
    full = -ed;
    if (ed < 0.03) {
      float top = topAt(p.xy);
      full = -max(ed, max(p.z - top, bottomOf(p.xy, top) - p.z));
    }
    return -ed;
  }
  float top = topAt(p.xy);
  float above = top - p.z;
  if (above < 0.0) {
    full = above;
    return max(above, -0.02);
  }
  full = min(min(-ed, above), p.z - bottomOf(p.xy, top));
  return full;
}

float bank(vec3 d, vec3 dir, vec3 up, float len, float wid, float soft) {
  float z = dot(d, dir);
  if (z < 0.02) return 0.0;
  float fade = smoothstep(0.02, 0.35, z);
  vec3 side = normalize(cross(up, dir));
  float x = dot(d, side) / z;
  float y = dot(d, up) / z;
  float dx = max(abs(x) - len, 0.0);
  float dy = max(abs(y) - wid, 0.0);
  return exp(-(dx * dx + dy * dy) * soft) * fade;
}

vec3 env(vec3 d, float t) {
  float sway = sin(t * 0.45) * 0.12;
  vec3 col = vec3(0.05, 0.048, 0.052);
  col += vec3(1.0, 0.98, 0.95) * smoothstep(0.86, 0.998, d.z) * 0.30;
  col += vec3(1.0, 0.96, 0.90) * bank(d, normalize(vec3(-0.55 + sway, 0.50, 0.67)), normalize(vec3(0.5, 0.86, 0.0)), 0.16, 0.16, 9.0) * 3.4;
  col += vec3(1.0, 0.99, 0.97) * bank(d, normalize(vec3(-0.86, -0.08, 0.50)), vec3(0.0, 1.0, 0.0), 0.05, 1.4, 60.0) * 3.6;
  col += vec3(0.86, 0.92, 1.0) * bank(d, normalize(vec3(0.88, 0.12 + sway, 0.46)), vec3(0.0, 1.0, 0.0), 0.04, 1.4, 70.0) * 2.8;
  col += vec3(1.0, 1.0, 1.0) * bank(d, normalize(vec3(0.0, 0.90, 0.44)), vec3(0.0, 0.0, 1.0), 1.2, 0.05, 50.0) * 2.4;
  col += vec3(0.90, 0.95, 1.0) * bank(d, normalize(vec3(0.10, -0.72, 0.68)), normalize(vec3(0.0, 0.7, 0.7)), 0.8, 0.3, 4.0) * 0.9;
  col += vec3(0.95, 0.96, 1.0) * bank(d, normalize(vec3(0.2, 0.35, -0.92)), vec3(1.0, 0.0, 0.0), 1.0, 0.25, 3.0) * 1.1;
  col += vec3(0.75, 0.76, 0.80) * bank(d, normalize(vec3(-0.6, 0.0, -0.8)), vec3(0.0, 1.0, 0.0), 0.06, 1.2, 40.0) * 1.6;
  col += vec3(0.12, 0.12, 0.13) * smoothstep(0.2, -0.6, d.y);
  return col;
}

vec3 envRough(vec3 r, float rough, float t) {
  vec3 sharp = env(r, t);
  if (rough < 0.06) return sharp;
  float k = rough * 0.9;
  vec3 wide = env(normalize(r + vec3(k, k * 1.2, 0.0)), t)
            + env(normalize(r - vec3(k * 1.1, k * 0.7, 0.0)), t)
            + env(normalize(r + vec3(-k * 0.6, -k, k * 0.4)), t);
  return mix(sharp, wide / 3.0, clamp(rough * 2.2, 0.0, 1.0));
}

vec3 toLinear(vec3 c) {
  return pow(max(c, vec3(0.0)), vec3(2.2));
}

vec3 shade(vec3 p, vec3 d, mat3 toObj, mat3 toView, inout float edgy) {
  float top = topAt(p.xy);
  float bottom = bottomOf(p.xy, top);
  float dTop = abs(top - p.z);
  float dBottom = abs(p.z - bottom);
  float ed = edgeDist(p.xy);
  bool front = dTop <= dBottom;

  float e = SPAN / 220.0;
  vec2 outward = vec2(0.0, 1.0);
  if (ed > -0.03) {
    vec2 sg = vec2(edgeDist(p.xy + vec2(e, 0.0)) - edgeDist(p.xy - vec2(e, 0.0)),
                   edgeDist(p.xy + vec2(0.0, e)) - edgeDist(p.xy - vec2(0.0, e)));
    outward = normalize(sg + vec2(1e-6));
  }
  float w = SPAN / 300.0;
  float face = front ? 1.0 : -1.0;
  vec2 hg = front
      ? vec2(topAt(p.xy + vec2(w, 0.0)) - top, topAt(p.xy + vec2(0.0, w)) - top) * 2.0
      : vec2(bottom - bottomAt(p.xy + vec2(w, 0.0)), bottom - bottomAt(p.xy + vec2(0.0, w))) * 2.0;
  float away = min(dTop, dBottom);
  float rim = smoothstep(-0.02, -0.004, ed) * smoothstep(0.0, 0.034, away);
  float stepW = smoothstep(0.12, 0.3, length(hg)) * smoothstep(0.006, 0.025, away) * (1.0 - rim);
  float sideW = max(rim, stepW);
  edgy = max(max(smoothstep(-0.07, -0.03, ed), smoothstep(0.06, 0.14, length(hg))), sideW);

  vec2 txy = p.xy - outward * max(ed + 0.025, 0.0);
  vec2 tuv = front ? frontUv(txy) : backUv(txy);
  vec2 uphill = normalize(hg + vec2(1e-6));
  vec2 inner = p.xy - outward * 0.03 * rim + uphill * 0.028 * stepW;
  vec2 cuv = front ? frontUv(inner) : backUv(inner);
  if (stepW > 0.01) {
    float w2 = SPAN / 110.0;
    vec2 hw = front
        ? vec2(topAt(p.xy + vec2(w2, 0.0)) - topAt(p.xy - vec2(w2, 0.0)), topAt(p.xy + vec2(0.0, w2)) - topAt(p.xy - vec2(0.0, w2)))
        : vec2(bottomAt(p.xy - vec2(w2, 0.0)) - bottomAt(p.xy + vec2(w2, 0.0)), bottomAt(p.xy - vec2(0.0, w2)) - bottomAt(p.xy + vec2(0.0, w2)));
    hg = mix(hg, hw * 1.2, 0.85);
  }
  vec3 base = toLinear((front ? sampleAt(uFrontColor, cuv) : sampleAt(uBackColor, cuv)).rgb);
  vec3 shotC = (front ? sampleAt(uFrontBeauty, tuv) : sampleAt(uBackBeauty, tuv)).rgb;
  vec2 pxy = p.xy;
  vec2 nraw = front ? frontNormal(frontUv(pxy), 0.9 / 640.0) : backNormal(backUv(pxy), 0.9 / 400.0);
  float rough = front ? frontPanel(inner, 1.0, 0.0) : backPanel(inner, 1.0, 0.0);
  float code = front ? frontPanel(inner, 1.0, 1.0) : backPanel(inner, 1.0, 1.0);

  vec2 nxy = nraw * 2.0 - 1.0;
  float nz = sqrt(max(1.0 - dot(nxy, nxy), 0.0));
  vec3 n = front ? vec3(nxy, nz) : vec3(-nxy.x, nxy.y, -nz);
  float steep = smoothstep(0.85, 0.5, nz) * (1.0 - sideW);
  if (steep > 0.01) {
    float w3 = SPAN / 240.0;
    vec2 gh = front
        ? vec2(topAt(p.xy + vec2(w3, 0.0)) - topAt(p.xy - vec2(w3, 0.0)), topAt(p.xy + vec2(0.0, w3)) - topAt(p.xy - vec2(0.0, w3)))
        : vec2(bottomAt(p.xy - vec2(w3, 0.0)) - bottomAt(p.xy + vec2(w3, 0.0)), bottomAt(p.xy - vec2(0.0, w3)) - bottomAt(p.xy + vec2(0.0, w3)));
    vec3 nh = normalize(vec3(-gh / (2.0 * w3), 1.0));
    nh = front ? nh : vec3(-nh.x, nh.y, -nh.z);
    n = normalize(mix(n, nh, steep));
  }
  vec3 wallN = rim > stepW ? vec3(outward, 0.0) : vec3(-normalize(hg + vec2(1e-6)) * face, 0.0);
  float zc = clamp((p.z - 0.5 * (top + bottom)) / max(0.5 * (top - bottom), 0.01), -1.0, 1.0);
  wallN = normalize(wallN + vec3(0.0, 0.0, zc * zc * zc * 0.35 * step(stepW, rim)));
  n = normalize(mix(n, wallN, sideW));

  float metal = clamp(1.0 - code * 2.0, 0.0, 1.0);
  float gem = clamp(code * 2.0 - 1.0, 0.0, 1.0);
  float lacquer = 1.0 - metal - gem;
  rough = mix(rough, 0.22, rim);

  float ink = 0.0;
  if (!front && sideW < 0.5) {
    vec2 q = vec2(0.5 - p.x / TEXT_SPAN * 0.5, 0.5 - p.y / TEXT_SPAN * 0.5);
    if (q.x > 0.0 && q.x < 1.0 && q.y > 0.0 && q.y < 1.0 && (q.x > 0.03 || q.y > 0.03)) {
      ink = texture(uText, vec2(q.x, mix(q.y, 1.0 - q.y, textFlip))).a;
    }
  }

  bool locked = uLocked > 0.5;

  vec3 v = -normalize(d);
  vec3 r = toView * reflect(normalize(d), n);
  float cosv = max(dot(n, v), 0.0);
  float t = uTime;
  float fres = pow(1.0 - cosv, 5.0);

  vec3 l = normalize(toObj * vec3(0.34, 0.78, 0.52));
  float coat = 0.04 + 0.96 * fres;
  vec3 col = vec3(0.0);
  {
    if (metal > 0.01) col += (pow(base, vec3(1.15)) * envRough(r, rough, t) * 1.2 + vec3(fres) * 0.12) * metal;
    if (lacquer > 0.01 || gem > 0.01) {
      vec3 sharp = env(r, t);
      col += (base * (0.30 + 0.70 * max(dot(n, l), 0.0)) * 0.9 + sharp * coat) * lacquer;
      col += (toLinear(shotC) * (0.9 + 0.3 * dot(sharp, vec3(0.15))) + sharp * coat * 0.6) * gem;
    }
  }
  col += base * 0.18 * sideW * (metal + lacquer);
  vec3 inkTone = locked ? vec3(0.04) : uInk;
  if (ink > 0.01) col = mix(col, inkTone * (0.3 + envRough(r, 0.45, t) * 0.7), ink * 0.94);

  col *= uLight;
  col = (col * (2.51 * col + 0.03)) / (col * (2.43 * col + 0.59) + 0.14);
  col = pow(clamp(col, 0.0, 1.0), vec3(1.0 / 2.2));
  float facing = smoothstep(0.80, 0.99, abs(d.z));
  vec3 shot = min(shotC * 1.07 + 0.012, vec3(1.0));
  col = mix(col, shot, (0.30 + 0.45 * facing) * (metal + lacquer) * (1.0 - sideW) * (1.0 - ink) * (1.0 - steep));
  if (locked) {
    float g = dot(col, vec3(0.299, 0.587, 0.114));
    g = clamp((g - 0.05) * 1.08, 0.0, 1.0);
    col = vec3(0.016) + vec3(pow(g, 1.45)) * vec3(0.70, 0.71, 0.74);
  }
  return col;
}

vec4 trace(vec3 o, vec3 d, float tFrom, float tOut, float px, int steps, mat3 toObj, mat3 toView, inout float edgy, inout float near) {
  float tPrev = tFrom;
  float tHit = -1.0;
  float best = -1.0;
  float tBest = tPrev;
  float tt = tPrev;
  float edd = 1.0;
  for (int i = 0; i < 340; i++) {
    if (i >= steps || tt > tOut) break;
    float s = depthIn(o + d * tt, edd);
    if (s >= 0.0) {
      tHit = tt;
      break;
    }
    if (edd > best) {
      best = edd;
      tBest = tt;
    }
    tPrev = tt;
    tt += clamp(-s * 0.8, 0.007, 0.03);
  }
  near = tHit < 0.0 ? tBest : tHit;
  if (tHit < 0.0) {
    if (best < -3.0 * px) return vec4(0.0);
    float a = tBest - 0.009, b = tBest + 0.009;
    for (int i = 0; i < 7; i++) {
      float m1 = mix(a, b, 0.382), m2 = mix(a, b, 0.618);
      float f1 = -1.0, f2 = -1.0;
      depthIn(o + d * m1, f1);
      depthIn(o + d * m2, f2);
      if (f1 > f2) b = m2; else a = m1;
    }
    float tm = 0.5 * (a + b);
    float fm = -1.0;
    depthIn(o + d * tm, fm);
    if (fm > best) {
      best = fm;
      tBest = tm;
    }
    edgy = best > -1.5 * px ? 1.0 : 0.0;
    float alpha = clamp(1.0 + best / px, 0.0, 1.0);
    if (alpha < 0.01) return vec4(0.0);
    float e2 = 0.0;
    return vec4(shade(o + d * tBest, d, toObj, toView, e2) * alpha, alpha);
  }
  float a = tPrev, b = tHit;
  for (int i = 0; i < 7; i++) {
    float m = 0.5 * (a + b);
    if (depthIn(o + d * m, edd) >= 0.0) b = m; else a = m;
  }
  return vec4(shade(o + d * b, d, toObj, toView, edgy), 1.0);
}

void main() {
  mapFlip = step(0.75, texture(uFrontSurface, vec2(0.002, 0.002)).r);
  textFlip = step(texture(uText, vec2(0.002, 0.002)).a, 0.5);
  vec2 fc = FlutterFragCoord().xy;
  float unit = 1.0 / (0.5 * min(uSize.x, uSize.y));
  vec2 uv = (fc - 0.5 * uSize) * unit;
  uv.y = -uv.y;

  vec3 ro = vec3(0.0, 0.0, 3.6);
  float ca = cos(-uAngle), sa = sin(-uAngle);
  float ct = cos(-uTilt), st = sin(-uTilt);
  mat3 toObj = mat3(ca, 0.0, -sa, 0.0, 1.0, 0.0, sa, 0.0, ca)
             * mat3(1.0, 0.0, 0.0, 0.0, ct, st, 0.0, -st, ct);
  mat3 toView = mat3(1.0, 0.0, 0.0, 0.0, ct, -st, 0.0, st, ct)
              * mat3(ca, 0.0, sa, 0.0, 1.0, 0.0, -sa, 0.0, ca);
  vec3 o = toObj * ro;
  vec3 d = toObj * normalize(vec3(uv * VIEW * uZoom, -1.0));

  vec3 lo = vec3(-SPAN * 0.5, -SPAN * 0.5, -ZHI);
  vec3 hi = vec3(SPAN * 0.5, SPAN * 0.5, ZHI);
  vec3 inv = 1.0 / d;
  vec3 tmin = min((lo - o) * inv, (hi - o) * inv);
  vec3 tmax = max((lo - o) * inv, (hi - o) * inv);
  float tIn = max(max(max(tmin.x, tmin.y), tmin.z), 0.0);
  float tOut = min(min(tmax.x, tmax.y), tmax.z) + 0.05;
  if (tOut <= tIn + 0.05) {
    fragColor = vec4(0.0);
    return;
  }

  float px = 2.0 * 3.6 * VIEW * uZoom / min(uSize.x, uSize.y);
  float edgy = 0.0, near = 0.0;
  vec4 acc = trace(o, d, tIn, tOut, px, 340, toObj, toView, edgy, near);
  if (acc.a < 0.004) {
    fragColor = vec4(0.0);
    return;
  }
  vec3 col = acc.rgb / acc.a;
  col += (fract(sin(dot(fc, vec2(12.9898, 78.233))) * 43758.5453) - 0.5) / 255.0;
  fragColor = vec4(col * acc.a, acc.a);
}
