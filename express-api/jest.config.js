module.exports = {
  testEnvironment: 'node',
  testMatch: ['<rootDir>/test/**/*.test.js'],
  reporters: ['default', ['jest-junit', {outputDirectory:'reports', outputName:'jest.xml'}]]
};
