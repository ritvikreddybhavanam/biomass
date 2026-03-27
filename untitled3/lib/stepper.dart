import 'package:flutter/material.dart';

class StepNavigationPage extends StatefulWidget {
  @override
  _StepNavigationPageState createState() => _StepNavigationPageState();
}

class _StepNavigationPageState extends State<StepNavigationPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Slider value (same as page index)
  double _sliderValue = 0;

  final int totalSteps = 3;

  void goNext() {
    if (_currentPage < totalSteps - 1) {
      _currentPage++;
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
      setState(() {
        _sliderValue = _currentPage.toDouble();
      });
    }
  }

  void goBack() {
    if (_currentPage > 0) {
      _currentPage--;
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
      setState(() {
        _sliderValue = _currentPage.toDouble();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Step Navigation Example")),
      body: Column(
        children: [
          SizedBox(height: 20),

          /// ----------- Slider -----------
          Slider(
            value: _sliderValue,
            min: 0,
            max: (totalSteps - 1).toDouble(),
            divisions: totalSteps - 1,
            label: "Step ${_currentPage + 1}",
            onChanged: (value) {
              setState(() {
                _sliderValue = value;
                _currentPage = value.toInt();
                _pageController.jumpToPage(_currentPage);
              });
            },
          ),

          /// ----------- Page Counter -----------
          Text(
            "Step ${_currentPage + 1} / $totalSteps",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          /// ----------- Pages -----------
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: NeverScrollableScrollPhysics(), // disable swipe
              children: [
                Center(
                  child: Text("Page 1 - Basic Details", style: TextStyle(fontSize: 22)),
                ),
                Center(
                  child: Text("Page 2 - Upload Photos", style: TextStyle(fontSize: 22)),
                ),
                Center(
                  child: Text("Page 3 - Review & Submit", style: TextStyle(fontSize: 22)),
                ),
              ],
            ),
          ),

          /// ----------- Next / Back Buttons -----------
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(onPressed: goBack, child: Text("Back")),
              ElevatedButton(onPressed: goNext, child: Text("Next")),
            ],
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}
