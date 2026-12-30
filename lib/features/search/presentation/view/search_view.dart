
import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_text_form_field.dart';
import 'package:byte_boutique/core/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _searchController = TextEditingController();

  
  final List<String> _items = const [
    'New T-Shirt',
    'Top T-shirt',
    'Programmer',
    'Shirt',
    'Black Shirt',
    'White Shirt',
  ];

  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filteredItems();

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.paddingHorizontal.w,
            vertical: 16.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context), 
              SizedBox(height: 18.h),
              _buildSearchBox(), 
              SizedBox(height: 22.h),
              Text('Shirt', style: TextStyles.medium16), 
              SizedBox(height: 10.h),
              Expanded(child: _buildHistoryList(results)), 
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 44.h,
      child: Row(
        children: [
          SizedBox(
            width: 201.w, 
            child: Row(
              children: [
                CircleButton(
                  icon: AppImages.arrowBackIosIcon,
                  onTap: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Center(
                    child: Text('Search', style: TextStyles.semiBold18),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          SizedBox(
            width: 51.w, 
            height: 24.h, 
            child: TextButton(
              onPressed: _clearSearch,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'Cancel',
                style: TextStyles.medium14.copyWith(color: AppColors.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildSearchBox() {
    return SizedBox(
      width: 335.w,
      height: 52.h,
      child: AppTextFormField(
        label: '',
        labelStyle: const TextStyle(fontSize: 0, height: 0), 
        hintText: 'Search Your Shirt',
        controller: _searchController,textInputAction: TextInputAction.search,
        onChanged: (value) => setState(() => _query = value.trim()),
        prefixIcon: Icon(
          Icons.search,
          color: AppColors.blueGrey,
          size: 20.r,
        ),
        suffixIcon: IconButton(
          onPressed: _onMicOrClearTap, 
          icon: Icon(
            _query.isEmpty ? Icons.mic_none : Icons.close,
            color: AppColors.blueGrey,
            size: 20.r,
          ),
        ),
      ),
    );
  }

  List<String> _filteredItems() {
    if (_query.isEmpty) return _items;
    return _items
        .where((item) => item.toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  Widget _buildHistoryList(List<String> items) {
    if (items.isEmpty) {
      return Center(
        child: Text('No matching shirts', style: TextStyles.medium14Grey),
      );
    }

    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => SizedBox(height: 6.h),
      itemBuilder: (context, index) {
        final item = items[index];
        return InkWell(
          onTap: () => _selectQuery(item), 
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 18.r,
                  color: AppColors.blueGrey,
                ),
                SizedBox(width: 14.w),
                Text(item, style: TextStyles.medium14Grey),
              ],
            ),
          ),
        );
      },
    );
  }


  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }
  void _onMicOrClearTap() {
    if (_query.isNotEmpty) {
      _clearSearch();
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Voice search is not connected yet')),
    );
  }
  void _selectQuery(String value) {
    _searchController.text = value;
    setState(() => _query = value);
  }
}