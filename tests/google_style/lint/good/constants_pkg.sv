// Google Verilog Style Guide: constants.
// GOOD: design-level constants live in a package as typed parameters.
package constants_pkg;
  parameter int NumChannels = 4;
  parameter int MaxPayloadBytes = 1500;
  // GOOD: boolean parameters are named with positive meaning.
  parameter bit EnableParity = 1;
endpackage
