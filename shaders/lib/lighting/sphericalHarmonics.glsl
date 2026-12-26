#ifndef SPHERICAL_HARMONICS_GLSL
#define SPHERICAL_HARMONICS_GLSL

// returns weights for coefficients given a direction, this is for L1 with 4 coefficients
void shBasisL1(vec3 dir, out float Y[4]) {
  Y[0] = 0.282095;

  Y[1] = 0.488603 * dir.y;
  Y[2] = 0.488603 * dir.z;
  Y[3] = 0.488603 * dir.x;
}

// and L2, with 9 coefficients
void shBasisL2(vec3 dir, out float Y[9]) {
  Y[0] = 0.282095;

  Y[1] = 0.488603 * dir.y;
  Y[2] = 0.488603 * dir.z;
  Y[3] = 0.488603 * dir.x;

  Y[4] = 1.092548 * dir.x * dir.y;
  Y[5] = 1.092548 * dir.y * dir.z;
  Y[6] = 0.315392 * (3.0 * dir.z * dir.z - 1.0);
  Y[7] = 1.092548 * dir.x * dir.z;
  Y[8] = 0.546274 * (dir.x * dir.x - dir.y * dir.y);
}

void addSHSampleL1(inout vec3 c[4], vec3 dir, vec3 sampleColor){
  float Y[4];
  shBasisL1(dir, Y);
  for(int i = 0; i < 4; i++){
    c[i] += sampleColor * Y[i];
  }
}

void addSHSampleL2(inout vec3 c[9], vec3 dir, vec3 sampleColor){
  float Y[9];
  shBasisL2(dir, Y);
  for(int i = 0; i < 9; i++){
    c[i] += sampleColor * Y[i];
  }
}

vec3 decodeSHL1(vec3 c[4], vec3 dir){
  vec3 result = vec3(0.0);
  float Y[4];
  shBasisL1(dir, Y);
  for(int i = 0; i < 4; i++){
    result += c[i] * Y[i];
  }

  return max0(result);
}

vec3 decodeSHL2(vec3 c[9], vec3 dir){
  vec3 result = vec3(0.0);
  float Y[9];
  shBasisL2(dir, Y);
  for(int i = 0; i < 9; i++){
    result += c[i] * Y[i];
  }

  return max0(result);
}

void convertRadianceToIrradianceL1(inout vec3 c[4]){
  c[0] *= PI;
  for (int i = 1; i < 4; ++i) c[i] *= 2.0 * PI / 3.0;
}

void convertRadianceToIrradianceL2(inout vec3 c[9]){
  c[0] *= PI;
  for (int i = 1; i < 4; ++i) c[i] *= 2.0 * PI / 3.0;
  for (int i = 4; i < 9; ++i) c[i] *= PI / 4.0;
}

#endif // SPHERICAL_HARMONICS_GLSL
