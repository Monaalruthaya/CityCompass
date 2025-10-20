import 'dart:convert';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:gp2_citycompass/model/image_location_model.dart';
import 'package:http/http.dart' as http;
import 'package:openai_dart/openai_dart.dart';

class Helper {
  static FirebaseAuth auth = FirebaseAuth.instance;

  
  static const String openAiApiKey = String.fromEnvironment('OPENAI_API_KEY');
  static const String googleMapApiKey = String.fromEnvironment('GOOGLE_MAPS_API_KEY');

  // step 1: get location details from image
  static Future askToGptForPlaceDetails(File file) async {
    String imageBase64 = base64Encode(await file.readAsBytes());
    try {
      final client = OpenAIClient(apiKey: openAiApiKey);

      Map successFormatJson = {
        'place': {
          'name': 'String',
          'address': 'String',
          'images': ['String without 404'],
          'description': 'String 5 lines',
          'latitude': 'number if available',
          'longitude': 'number if available',
        },
      };

      Map notFoundFormatJson = {
        'error':
            'This is place finder mobile application, so provide message like: Details may not found, our AI is constantly learning!',
      };

      final res = await client.createChatCompletion(
        request: CreateChatCompletionRequest(
          model: const ChatCompletionModel.modelId('gpt-4o'),
          messages: [
            const ChatCompletionMessage.system(
              content: 'You are a helpful assistant, capable of identifying place in images.',
            ),
            ChatCompletionMessage.system(
              content:
                  'Please provide the place details in JSON format. For successful response please follow this format ${jsonEncode(successFormatJson)}',
            ),
            ChatCompletionMessage.system(
              content: 'For failed response please follow this format ${jsonEncode(notFoundFormatJson)}',
            ),
            ChatCompletionMessage.user(
              content: ChatCompletionUserMessageContent.parts(
                [
                  const ChatCompletionMessageContentPart.text(
                    text: 'What place name can you detect in this image?',
                  ),
                  ChatCompletionMessageContentPart.image(
                    imageUrl: ChatCompletionMessageImageUrl(
                      url: 'data:image/jpeg;base64,$imageBase64',
                    ),
                  ),
                ],
              ),
            ),
          ],
          temperature: 0,
        ),
      );

      if (res.choices.isNotEmpty) {
        final choice =
