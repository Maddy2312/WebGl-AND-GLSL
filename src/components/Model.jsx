import React, { useMemo } from "react";
import { OrbitControls } from "@react-three/drei";
import * as THREE from "three";

import vertexShader from "../shaders/Vertex.glsl";
import fragmentShader from "../shaders/Fragment.glsl";

const Model = () => {
  const material = useMemo(() => {
    return new THREE.ShaderMaterial({
      vertexShader,
      fragmentShader,
      uniforms: {
        uTime: { value: 0 },
      },
    });
  }, []);

  return (
    <>
      <ambientLight intensity={2} />
      <OrbitControls />
      <mesh material={material}>
        <sphereGeometry args={[1, 64, 64]} />
      </mesh>
    </>
  );
};

export default Model;