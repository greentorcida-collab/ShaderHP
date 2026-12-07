#version 120

attribute vec4 mc_Entity;
attribute vec2 mc_midTexCoord;

uniform float frameTimeCounter;
uniform vec3 cameraPosition;
uniform mat4 gbufferModelView;
uniform mat4 gbufferModelViewInverse;

varying vec2 texcoord;
varying vec2 lmcoord;
varying vec4 glcolor;
varying vec3 normal;
varying float dist;

void main() {
    texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    lmcoord = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
    lmcoord = clamp((lmcoord - 0.03125) * 1.06667, 0.0, 1.0);
    glcolor = gl_Color;

    vec4 pos = gbufferModelViewInverse * (gl_ModelViewMatrix * gl_Vertex);
    normal = mat3(gbufferModelViewInverse) * (gl_NormalMatrix * gl_Normal);

    vec3 wp = pos.xyz + cameraPosition;
    float t = frameTimeCounter;
    float w1 = sin(t * 2.0 + wp.x * 0.9 + wp.z * 0.6);
    float w2 = sin(t * 1.4 + wp.z * 1.1 - wp.x * 0.4);

    // rumput & bunga: hanya bagian atas yang goyang
    if (mc_Entity.x == 10031.0 && texcoord.y < mc_midTexCoord.y) {
        pos.x += w1 * 0.07;
        pos.z += w2 * 0.05;
    }
    // daun: goyang halus
    if (mc_Entity.x == 10018.0) {
        pos.x += w1 * 0.025;
        pos.y += w2 * 0.012;
        pos.z += w2 * 0.025;
    }

    dist = length(pos.xyz);
    gl_Position = gl_ProjectionMatrix * (gbufferModelView * pos);
}
