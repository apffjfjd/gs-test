
package com.genai.gs_java;

import java.util.Scanner;

/**
 * 소수를 판별하는 유틸리티 클래스입니다.
 */
public class PrimeChecker {

    /**
     * 주어진 수가 소수인지 확인합니다.
     *
     * @param number 확인할 수
     * @return 소수이면 true, 그렇지 않으면 false
     */
    public static boolean isPrime(int number) {
        if (number <= 1) {
            return false;
        }
        if (number == 2) {
            return true;
        }
        if (number % 2 == 0) {
            return false;
        }
        for (int i = 3; i <= Math.sqrt(number); i += 2) {
            if (number % i == 0) {
                return false;
            }
        }
        return true;
    }

    /**
     * 사용자 입력을 받아 소수 여부를 판단하고 결과를 출력합니다.
     */
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        System.out.print("판별할 수를 입력하세요: ");
        int number = scanner.nextInt();
        scanner.close();

        if (isPrime(number)) {
            System.out.println(number + "은 소수입니다.");
        } else {
            System.out.println(number + "은 소수가 아닙니다.");
        }
    }
}