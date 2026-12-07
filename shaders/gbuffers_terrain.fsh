#version 120

uniform sampler2D texture;
uniform vec3 fogColor;
uniform vec3 sunPosition;
uniform mat4 gbufferModelViewInverse;
uniform float far;

varying vec2 texcoord;
varying vec2 lmcoord;
varying vec4 glcolor;
varying vec3 normal;
varying float dist;

void main() {
    vec4 tex = texture2D(texture, texcoord);
    if (tex.a < 0.1) discard;
    vec3 albedo = tex.rgb * glcolor.rgb;

    vec3 n = normalize(normal);
    vec3 sunDir = normalize(mat3(gbufferModelViewInverse) * sunPosition);
    float day = smoothstep(-0.1, 0.25, sunDir.y);

    float sky = lmcoord.y;
    float blk = lmcoord.x;

    // cahaya matahari palsu (tanpa shadow), hangat
    float diff = max(dot(n, sunDir), 0.0) * 0.8 + 0.2 * max(n.y, 0.0);
    vec3 sunCol = vec3(1.25, 1.0, 0.7) * diff * day * sky * sky;

    // cahaya langit sisi bayangan: kebiruan
    vec3 skyCol = mix(vec3(0.04, 0.05, 0.10), vec3(0.42, 0.55, 0.80), day);
    vec3 amb = skyCol * (0.6 + 0.4 * n.y) * sky;

    // cahaya obor oranye
    vec3 blkCol = vec3(1.0, 0.55, 0.25) * pow(blk, 3.0) * 1.2;

    vec3 light = sunCol + amb + blkCol + 0.02;
    vec3 col = albedo * light;

    // kabut
    float f = smoothstep(far * 0.3, far * 0.95, dist);
    col = mix(col, fogColor, f * 0.85);

    gl_FragData[0] = vec4(col, tex.a);
}
