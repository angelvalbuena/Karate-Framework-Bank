
function fn() {
  var env = karate.env || 'bank';
  var config = { baseUrl: '', authToken: '', bankBaseUrl: '' };

  if (env == 'dummy') {
      config.baseUrl = 'https://dummyjson.com';

      var auth = karate.callSingle('classpath:features/auth/login.feature');
      config.authToken = auth.token;
  }

  if (env == 'bank') {
      config.bankBaseUrl = 'http://1.8.0.141/BctBanking';

  }

  return config;
}
