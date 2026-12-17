var result = parseInt('hello', 10);
console.log(result, 'test');
console.log(1 / 0);
var tmpQuery = 'https://pasta.lternet.edu/package/search/eml?defType=edismax&q=scope:knb-lter-jrn&rows=10000';
console.log(tmpQuery)

function avg() {
    var sum = 0;
    for (var i = 0; i < arguments.length; i++) {
      sum += arguments[i];
    }
    return sum / arguments.length;
  }
  

console.log(avg(2, 3, 4, 5)); // 3.5
  