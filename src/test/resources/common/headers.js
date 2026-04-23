
function fn() {
  return {
    Authorization: 'Bearer ' + karate.get('authToken'),
    'Content-Type': 'application/json'
  };
}
