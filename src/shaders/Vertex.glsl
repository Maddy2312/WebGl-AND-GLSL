precision mediump float;

// attribute vec3 position;

// uniform mat4 projectionMatrix;
// uniform mat4 modelViewMatrix;

// uniform mat4 modelMatrix;
// uniform mat4 viewMatrix;
uniform float uTime;

varying vec2 vUv;
varying vec3 vNormal;


void main() {
//     Easy memory trick
// attribute = per vertex
// uniform = same everywhere

    // Transform -> position, scale, rotation
    // modelMatrix -> position, scale, rotation of our model
    // view Matrix -> position, orientation of our camera
    // projectMatrix -> projects our object onto the screen

    // vec3 pos = position;
    // pos.y += sin(uTime);
    // gl_Position = vec4(pos, 1.0);
    vUv = uv;

    vec3 pos = position;

    // cloth wave motion
    pos.z += sin(pos.x * 5.0 + uTime * 2.0) * 0.15;
    pos.z += cos(pos.y * 5.0 + uTime * 2.0) * 0.15;

    // lighting fix
    vNormal = normalMatrix * normal;


    gl_Position = projectionMatrix * modelViewMatrix * vec4(pos, 1.0);
}