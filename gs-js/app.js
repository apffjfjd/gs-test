// app.js


// 정수 배열을 입력받아 평균을 계산하는 프로그램


const readline = require('readline');


// 입력 처리 설정

const rl = readline.createInterface({

  input: process.stdin,

  output: process.stdout

});


// 배열 입력 받기

rl.question('정수 배열을 입력하세요 (예: 1 2 3 4 5): ', (input) => {

  const numbers = input.split(' ').map(Number);


  // 배열이 비어있을 경우 처리

  if (numbers.length === 0) {

    console.log('입력된 배열이 비어 있습니다.');

    rl.close();

    return;

  }


  // 평균 계산

  const sum = numbers.reduce((acc, num) => acc + num, 0);

  const average = sum / numbers.length;


  // 결과 출력

  console.log(`평균: ${average}`);


  rl.close();

});