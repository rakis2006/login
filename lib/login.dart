import 'package:flutter/material.dart';
import 'package:sign_in_button/sign_in_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 背景画像
          Positioned.fill(
            child: Image.asset(
              'assets/images/rogin.jpg', // パスが正しいか確認してください
              fit: BoxFit.cover,
            ),
          ),

          // コンテンツ（ボタン類）
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Column(
                children: [
                  // 上部に大きな空白を作り、ボタンを下に押し下げる
                  const Spacer(flex: 5), 

                  // Googleボタン
                  SizedBox(
                    width: double.infinity,
                    child: SignInButton(
                      Buttons.google,
                      text: "Googleでログイン",
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Appleボタン
                  SizedBox(
                    width: double.infinity,
                    child: SignInButton(
                      Buttons.apple,
                      text: "Appleでログイン",
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(height: 12),

                  // メールボタン
                  SizedBox(
                    width: double.infinity,
                    child: SignInButtonBuilder(
                      text: 'メールアドレスでログイン',
                      icon: Icons.email,
                      onPressed: () {},
                      backgroundColor: Colors.blueGrey,
                    ),
                  ),

                  // 下部に適度な余白を作る
                  const Spacer(flex: 1), 
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}