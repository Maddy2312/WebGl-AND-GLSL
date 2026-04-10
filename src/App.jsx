import { Canvas } from "@react-three/fiber";
import React from "react";
import Model from "./components/Model.jsx";
import "./App.css";
const App = () => {
  return (
    <Canvas>
      <Model />
    </Canvas>
  );
};

export default App;
