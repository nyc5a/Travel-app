import 'package:flutter/material.dart';
import 'package:travel_app/widget/app_drawer.dart';

class FiltrsScreen extends StatefulWidget {
  static const screenRoute = '/filters';

  final void Function(Map<String, bool>) saveFilters;
  final Map<String, bool> currentFilters;

  FiltrsScreen(this.currentFilters, this.saveFilters);

  @override
  State<FiltrsScreen> createState() => _FiltrsScreenState();
}

class _FiltrsScreenState extends State<FiltrsScreen> {
  var _Sommer = false;
  var _Winter = false;
  var _Family = false;

  @override
  initState() {
    _Sommer = widget.currentFilters['summer'] ?? false;
    _Winter = widget.currentFilters['winter'] ?? false;
    _Family = widget.currentFilters['family'] ?? false;
    super.initState();
  }

  Widget buildSwitchListTile(
    String title,
    String subtitle,
    bool currentValue,
    ValueChanged<bool> updateValue,
  ) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      value: currentValue,
      onChanged: updateValue,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الفلترة'),
        actions: [
          IconButton(
            onPressed: () {
              final selectedFilters = {
                'summer': _Sommer,
                'winter': _Winter,
                'family': _Family,
              };
              widget.saveFilters(selectedFilters);
            },
            icon: Icon(Icons.save),
          ),
        ],
      ),
      drawer: AppDrawer(),
      body: Column(
        children: [
          SizedBox(height: 50),
          Expanded(
            child: ListView(
              children: [
                buildSwitchListTile(
                  'الرحلات الصيفية',
                  'إظهار الرحلات في فصل الصيف فقط',
                  _Sommer,
                  (newValue) {
                    setState(() {
                      _Sommer = newValue;
                    });
                  },
                ),
                buildSwitchListTile(
                  'الرحلات الشتوية',
                  'إظهار الرحلات في فصل الشتاء فقط',
                  _Winter,
                  (newValue) {
                    setState(() {
                      _Winter = newValue;
                    });
                  },
                ),
                buildSwitchListTile(
                  'الرحلات العائلية',
                  'إظهار الرحلات التي للعائلات فقط',
                  _Family,
                  (newValue) {
                    setState(() {
                      _Family = newValue;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
