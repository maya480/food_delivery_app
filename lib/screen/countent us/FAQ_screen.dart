import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons_order.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/core/constance.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  String selectedCategory = "";
  final Map<String, List<Map<String, String>>> faqData = {
    "General": [
      {
        "question": "What is YumQuick?",
        "answer":
            "YumQuick is a food delivery app that allows you to\n browse restaurants and order meals easily.",
      },
      {
        "question": "How do I place an order?",
        "answer":
            "Choose a restaurant, add items to your cart,\n select your address and payment method, then confirm your order.",
      },
      {
        "question": "Is there a minimum order amount?",
        "answer":
            "Yes, the minimum order amount depends \non the restaurant and is shown on its page.",
      },
    ],
    "Account": [
      {
        "question": "How do I create an account?",
        "answer":
            "You can sign up using your phone number or email address and verify your account.",
      },
      {
        "question": "Forgot your password?",
        "answer":
            "Tap on 'Forgot Password' on the login screen and follow the instructions to reset it.",
      },
      {
        "question": "How do I change my address?",
        "answer":
            "Go to your profile and manage your saved addresses from the address section.",
      },
    ],
    "Services": [
      {
        "question": "How can I place an order?",
        "answer":
            "You can browse restaurants, select your meals,\n add them to the cart,\n and complete the payment in the app",
      },
      {
        "question": "How do I leave feedback or review?",
        "answer":
            "After your order is delivered, the app lets you\n rate the service and write a review for the restaurant",
      },
      {
        "question": "How do I report a problem with my order?",
        "answer":
            "You can contact customer support through the app\n to report issues like wrong items, late delivery, or missing food",
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      paddings: const EdgeInsets.only(top: 13),
      appbarTitle: 'Help & FAQs'.tr(),
      padding: const EdgeInsets.only(top: 1),
      title: Text(
        'How Can We Help You?'.tr(),
        textAlign: TextAlign.start,
        style: const TextStyle(color: seconderyColor, fontSize: 14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: CustomButtonsOrder(
                    backgroundcolor: seconderyColor,
                    text: 'Contact Us'.tr(),
                    size: 15,
                    isSelected: false,
                    onPressed: () {
                      Navigator.pushNamed(context, '/countentus');
                    },
                    color: forthColore,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: CustomButtonsOrder(
                    backgroundcolor: forthColore,
                    text: 'FAQ'.tr(),
                    size: 15,
                    isSelected: true,
                    onPressed: () {
                      Navigator.pushNamed(context, '/faqscreen');
                    },
                    color: seconderyColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: CustomButtonsOrder(
                    backgroundcolor: selectedCategory == "General"
                        ? forthColore
                        : seconderyColor,
                    text: 'General'.tr(),
                    size: 13,
                    isSelected: true,
                    onPressed: () {
                      setState(() {
                        selectedCategory = "General";
                      });
                    },
                    color: forthColore,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: CustomButtonsOrder(
                    backgroundcolor: selectedCategory == "Account"
                        ? forthColore
                        : seconderyColor,
                    text: 'Account'.tr(),
                    size: 12,
                    isSelected: false,
                    onPressed: () {
                      setState(() {
                        selectedCategory == "Account";
                      });
                    },
                    color: seconderyColor,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: CustomButtonsOrder(
                    backgroundcolor: selectedCategory == "Services"
                        ? forthColore
                        : seconderyColor,
                    text: 'Services'.tr(),
                    size: 12,
                    isSelected: false,
                    onPressed: () {
                      setState(() {
                        selectedCategory == "Services";
                      });
                    },
                    color: forthColore,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: SizedBox(
                    height: 30,
                    child: TextFormField(
                      decoration: InputDecoration(
                        suffixIcon: const Icon(
                          Icons.swap_horizontal_circle_rounded,
                          color: seconderyColor,
                        ),
                        hintText: 'Search'.tr(),
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: (faqData[selectedCategory] ?? []).length,
                itemBuilder: (context, index) {
                  var item = (faqData[selectedCategory] ?? [])[index];
                  return Column(
                    children: [
                      ExpansionTile(
                        collapsedTextColor: seconderyColor,
                        showTrailingIcon: true,
                        iconColor: seconderyColor,
                        title: Text(
                          item["question".tr()]!.tr(),
                          style: const TextStyle(color: seconderyColor),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              item["answer".tr()]!.tr(),
                              style: const TextStyle(fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                      if (index < faqData[selectedCategory]!.length + 1)
                        const Divider(
                          thickness: 1,
                          indent: 20,
                          endIndent: 20,
                          color: forthColore,
                        ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
