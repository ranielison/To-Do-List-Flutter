import 'package:flutter/material.dart';
import 'package:to_do_flutter/app/core/enums/filter_type.dart';
import 'package:to_do_flutter/app/core/theme/app_colors.dart';

class FilterSelector extends StatelessWidget {
  final FilterType filter;
  final Function(FilterType) onChangeFilter;

  const FilterSelector({
    super.key,
    required this.filter,
    required this.onChangeFilter,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => onChangeFilter(FilterType.all),
              child: Container(
                decoration: BoxDecoration(
                  color: filter == FilterType.all
                      ? AppColors.secondaryColor
                      : AppColors.gray,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(21),
                    bottomLeft: Radius.circular(21),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  'All',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: filter == FilterType.all
                        ? AppColors.white
                        : AppColors.secondaryColor,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => onChangeFilter(FilterType.pending),
              child: Container(
                decoration: BoxDecoration(
                  color: filter == FilterType.pending
                      ? AppColors.secondaryColor
                      : AppColors.gray,
                ),
                alignment: Alignment.center,
                child: Text(
                  'pending',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: filter == FilterType.pending
                        ? AppColors.white
                        : AppColors.primaryColor,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => onChangeFilter(FilterType.done),
              child: Container(
                decoration: BoxDecoration(
                  color: filter == FilterType.done
                      ? AppColors.secondaryColor
                      : AppColors.gray,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(21),
                    bottomRight: Radius.circular(21),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  'done',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: filter == FilterType.done
                        ? AppColors.white
                        : AppColors.primaryColor,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
