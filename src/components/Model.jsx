import React, { useMemo, useRef } from "react";
import { OrbitControls } from "@react-three/drei";
import * as THREE from "three";

import vertexShader from "../shaders/Vertex.glsl";
import fragmentShader from "../shaders/Fragment.glsl";
import { useFrame } from "@react-three/fiber";

const Model = () => {
  const materialRef = useRef()

useFrame((state) => {
  materialRef.current.uniforms.uTime.value = state.clock.elapsedTime
})
  return (
    <>
      <ambientLight intensity={2} />
      <OrbitControls />
      <mesh>
    <planeGeometry args={[1, 1, 128, 128]} />
    <shaderMaterial
      side={THREE.DoubleSide}
      ref={materialRef}
      uniforms={{
        uTime: { value: 0 }
      }}
      vertexShader={vertexShader}
      fragmentShader={fragmentShader}
    />
  </mesh>
    </>
  );
};

export default Model;