precision mediump float;

uniform float uTime;
struct Light {
    vec3 position;
    vec3 color;
    float intensity;
};
varying vec2 vUv;
varying vec3 vNormal;

void main() {
    // vec3 color = vec3(0.1, 0.1, 1.0);
    //     // float, double, int, uint
//     // vec2 → 2D (UV, screen) xy
//     // vec3 → 3D (position, color) xyz
//     // vec4 → 3D + extra (alpha / homogeneous coords) xyzw

//     // ivec2	(1, 2) 
//     // ivec3	(1, 2, 3)
//     // ivec4	(1, 2, 3, 4)

//     // USE FOR
//     // pixel coordinates
//     // indexing arrays
//     // loops
//     // texture texel positions

// // | Type    | Example                    |
// // | ------- | -------------------------- |
// // | `bvec2` | (true, false)              |
// // | `bvec3` | (true, true, false)        |
// // | `bvec4` | (false, true, false, true) |

// // | Type   | Stores | Example    |
// // | ------ | ------ | ---------- |
// // | `vec`  | float  | 1.2, 3.4   |
// // | `ivec` | int    | 1, 2, 3    |
// // | `bvec` | bool   | true/false |

// // 🔥 Quick intuition
// // vec → smooth values (position, color)
// // ivec → exact numbers (grid, pixels)
// // bvec → decision making (on/off, mask)

//     // vec2 color = vec2(1.0,1.0);
//     // vec3 color = vec3(1.0,1.0, 1.0);
//     // vec4 color = vec4(1.0, 0.5, 1.0, 1.0);
//     // ivec4 grid = ivec4(1, 1, 1, 30);

    // Light light1;
    // light1.position = vec3(1.0, 2.0, 3.0);
    // light1.color = vec3(1.0, 1.0, 1.0);
    // light1.intensity = 2.0;
    // vec3 color = light1.color * light1.intensity;
    // vec3 color = clamp(vec3(2.0, 1.0, -1.0), 0.0, 1.0);
    // vec3 color = vec3(0.1, 0.8, 0.3);
    // color.x = abs(sin(uTime))*0.2;
    // color.y = abs(sin(uTime))*0.5;
    // color.z = abs(sin(uTime))*0.8;

    // vec3 red = vec3(1.0, 0.0, 0.0);
    // vec3 blue = vec3(0.0, 0.0, 1.0);

// float t = abs(sin(uTime)); // 0 → 1
// float t = abs(cos(uTime)); // 1 → 0

    // vec3 color = mix(red, blue, 1.0);


vec3 pink = vec3(1.0, 0.2, 0.8);
    vec3 blue = vec3(0.2, 0.5, 1.0);

    // gradient
    vec3 color = mix(pink, blue, vUv.x);

    // simple light
    vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
    float light = dot(normalize(vNormal), lightDir);
    light = light * 0.5 + 0.5;

    color *= light;

    gl_FragColor = vec4(color, 1.0);
}