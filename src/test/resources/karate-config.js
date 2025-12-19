function fn() {
  var config = {
    baseUrl: 'https://jsonplaceholder.typicode.com'
  };

  karate.log('Base URL:', config.baseUrl);
  return config;
}