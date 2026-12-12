import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../bloc/home_cubit.dart';
import '../bloc/home_state.dart';
import '../widgets/home_offer_card.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _cityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().fetchHomeData(clearCity: true, clearType: true);
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {
        if (state.errorMessage != null && state.items.isNotEmpty) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.primary,
            elevation: 0,
            centerTitle: true,
            title: Text('Home', style: AppTextStyles.font20BoldBlack),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  controller: _cityController,
                  decoration: InputDecoration(
                    hintText: 'ابحث بالمدينة (اتركه فارغاً لعرض الكل)',
                    border: const OutlineInputBorder(),
                    isDense: true,
                    suffixIcon: _cityController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _cityController.clear();
                              setState(() {});
                              context.read<HomeCubit>().searchByCity('');
                            },
                          )
                        : const Icon(Icons.search),
                  ),
                  onChanged: (_) => setState(() {}),
                  onSubmitted: (value) =>
                      context.read<HomeCubit>().searchByCity(value),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('الكل'),
                      selected: state.selectedType == null,
                      onSelected: (_) =>
                          context.read<HomeCubit>().filterByType(null),
                    ),
                    ChoiceChip(
                      label: const Text('طيران'),
                      selected: state.selectedType == 'Flight',
                      onSelected: (_) =>
                          context.read<HomeCubit>().filterByType('Flight'),
                    ),
                    ChoiceChip(
                      label: const Text('فنادق'),
                      selected: state.selectedType == 'Hotel',
                      onSelected: (_) =>
                          context.read<HomeCubit>().filterByType('Hotel'),
                    ),
                  ],
                ),
              ),
              Expanded(child: _buildBody(context, state)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, HomeState state) {
    switch (state.status) {
      case HomeStatus.initial:
      case HomeStatus.loading:
        return const Center(child: CircularProgressIndicator());

      case HomeStatus.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.errorMessage ?? 'حدث خطأ أثناء تحميل البيانات',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context.read<HomeCubit>().fetchHomeData(),
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          ),
        );

      case HomeStatus.empty:
        return RefreshIndicator(
          onRefresh: () =>
              context.read<HomeCubit>().fetchHomeData(isRefresh: true),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: const [
              SizedBox(height: 160),
              Center(child: Text('لا توجد رحلات أو فنادق متاحة حالياً')),
            ],
          ),
        );

      case HomeStatus.loaded:
        return RefreshIndicator(
          onRefresh: () =>
              context.read<HomeCubit>().fetchHomeData(isRefresh: true),
          child: GridView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            itemCount: state.items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // عدد العناصر في السطر الواحد
              crossAxisSpacing: 12, // المسافة الأفقية بين البطاقات
              mainAxisSpacing: 12, // المسافة الرأسية بين الصفوف
              mainAxisExtent:
                  255, // ارتفاع ثابت مناسب لـ HomeOfferCard لتجنب overflow
            ),
            itemBuilder: (context, index) {
              final item = state.items[index];

              return HomeOfferCard(
                item: item,
                onTap: () {},
                onBookPressed: () {},
                onFavoritePressed: () {},
              );
            },
          ),
        );
    }
  }
}
