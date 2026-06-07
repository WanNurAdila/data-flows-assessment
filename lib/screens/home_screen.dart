import 'package:data_flows_assessment/components/item_card.dart';
import 'package:data_flows_assessment/gen/assets.gen.dart';
import 'package:data_flows_assessment/screens/mall_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart'
    show MasonryGridView;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color(0xff244B3A),
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          toolbarHeight: 0,
          backgroundColor: const Color(0xff244B3A),
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              children: [
                _BuildHeader(),
                _buildBanner(),
                _BuildSelectionButton(),
                _BuildNewServiceSection(),
                _BuildDiscoveriesSection(),
                _BuildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Assets.homeBanner.image();
  }
}

class _BuildHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff244B3A),
      width: .infinity,
      child: Column(
        children: [
          _buildConstantText(),
          _buildAppointmentWidget(),
          _buildAccountDetail(),
        ],
      ),
    );
  }

  Widget _buildConstantText() {
    return const Column(
      children: [
        Text('LOGO', style: TextStyle(color: Colors.white, fontSize: 40)),
        Row(
          children: [
            Expanded(child: Divider(thickness: 1, color: Colors.grey)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'NEXT APPOINTMENT',
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
            ),
            Expanded(child: Divider(thickness: 1, color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  Widget _buildAppointmentWidget() {
    return Padding(
      padding: const .symmetric(horizontal: 17, vertical: 14),
      child: Row(
        children: [
          IntrinsicWidth(
            child: _buildAppointmentItem(
              '14 Oct 2020',
              Assets.iconCalender.image(width: 12),
            ),
          ),
          const SizedBox(width: 20),
          IntrinsicWidth(
            child: _buildAppointmentItem(
              '12.30 PM',
              Assets.iconClockPng_.image(width: 12),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: _buildAppointmentItem(
              '123 Plant Street, Unit 1/1 Maple Wood District',
              Assets.iconLocationPng_.image(width: 12),
            ),
          ),
          const SizedBox(width: 6),
          IntrinsicWidth(child: Assets.iconArrowPng_.image(height: 25)),
        ],
      ),
    );
  }

  Widget _buildAccountDetail() {
    return Container(
      margin: const .only(left: 20, right: 20, bottom: 28),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: .circular(28),
      ),
      child: IntrinsicHeight(
        child: Row(
          mainAxisAlignment: .spaceEvenly,
          children: [
            _buildAccountDetailItem('Credit', 'RM100.00'),
            const VerticalDivider(thickness: 0.5, color: Color(0xffCBCBCB)),
            _buildAccountDetailItem('Credit', '10'),
            const VerticalDivider(thickness: 0.5, color: Color(0xffCBCBCB)),
            _buildAccountDetailItem('Credit', '1'),
          ],
        ),
      ),
    );
  }

  Widget _buildAppointmentItem(String text, Widget asset) {
    return RichText(
      overflow: .ellipsis,
      text: TextSpan(
        children: [
          WidgetSpan(
            alignment: .middle,
            child: Padding(padding: const .only(right: 8), child: asset),
          ),
          TextSpan(
            text: text,
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountDetailItem(String label, String value) {
    return Padding(
      padding: const .symmetric(vertical: 7),
      child: Wrap(
        direction: .vertical,
        crossAxisAlignment: .center,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: Color(0xff244B3A),
              fontSize: 10,
              fontWeight: .w400,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xff244B3A),
              fontSize: 14,
              fontWeight: .bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _BuildSelectionButton extends StatelessWidget {
  final _buttons = [
    Assets.buttonShop,
    Assets.buttonServices,
    Assets.buttonPosts,
  ];

  final _icons = [
    Assets.buttonIcon1,
    Assets.buttonIcon2,
    Assets.buttonIcon3,
    Assets.buttonIcon4,
    Assets.buttonIcon5,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 17),
        SizedBox(
          height: 50,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: .horizontal,
            itemCount: _buttons.length,
            itemBuilder: (ctx, idx) {
              return _buttons[idx].image(height: 50, width: 110);
            },
          ),
        ),
        const SizedBox(height: 22),
        Container(
          height: 78,
          padding: const .only(left: 16),
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: .horizontal,
            itemCount: _icons.length,
            itemBuilder: (ctx, idx) {
              return Padding(
                padding: const .only(right: 10),
                child: _icons[idx].image(height: 78, width: 78),
              );
            },
          ),
        ),
        const SizedBox(height: 22),
      ],
    );
  }
}

class _BuildNewServiceSection extends StatefulWidget {
  @override
  State<_BuildNewServiceSection> createState() =>
      _BuildNewServiceSectionState();
}

class _BuildNewServiceSectionState extends State<_BuildNewServiceSection> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xffF4F4F4),
      padding: const .all(25),
      child: Column(
        children: [
          _buildText(context),
          const SizedBox(height: 14),
          _buildListView(),
          const SizedBox(height: 24),
          _buildIconListView(),
        ],
      ),
    );
  }

  Widget _buildText(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      crossAxisAlignment: .start,
      children: [
        const Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'NEW SERVICES',
              style: TextStyle(fontSize: 14, fontWeight: .bold),
            ),
            Text(
              'Recommended based on your preference',
              style: TextStyle(
                fontSize: 12,
                fontWeight: .w400,
                color: Color(0xff707070),
              ),
            ),
          ],
        ),

        InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const MallScreen()),
          ),
          child: const Text(
            'View All',
            style: TextStyle(fontSize: 10, color: Color(0xff707070)),
          ),
        ),
      ],
    );
  }

  Widget _buildListView() {
    return SizedBox(
      height: 320,
      child: ListView.builder(
        scrollDirection: .horizontal,
        shrinkWrap: true,
        itemCount: 8,
        itemBuilder: (ctx, idx) {
          return const Padding(padding: .only(right: 8), child: ItemCard());
        },
      ),
    );
  }

  Widget _buildIconListView() {
    final icons = [
      Assets.shopPlantsIcon1,
      Assets.shopPlantsIcon2,
      Assets.shopPlantsIcon3,
      Assets.shopPlantsIcon4,
      Assets.shopPlantsIcon5,
    ];

    return Column(
      mainAxisSize: .min,
      children: [
        SizedBox(
          height: 60,
          child: Stack(
            children: [
              Padding(
                padding: const .only(left: 80),
                child: ListView.builder(
                  controller: _scrollController,
                  scrollDirection: .horizontal,
                  itemCount: icons.length * 2,
                  itemBuilder: (ctx, idx) {
                    return Padding(
                      padding: const .only(right: 8),
                      child: icons[idx % icons.length].image(
                        width: 60,
                        height: 60,
                      ),
                    );
                  },
                ),
              ),
              Container(
                alignment: .topLeft,
                width: 100,
                color: const Color(0xffF4F4F4),
                child: Assets.shopPlantsIconMain.image(
                  height: 60,
                  width: 80,
                  fit: .contain,
                ),
              ),
              Positioned(
                left: 100,
                top: 0,
                bottom: 0,
                width: 40,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xffF4F4F4),
                        const Color(0xffF4F4F4).withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        AnimatedBuilder(
          animation: _scrollController,
          builder: (context, _) {
            if (!_scrollController.hasClients ||
                !_scrollController.position.hasContentDimensions) {
              return const SizedBox(height: 8);
            }

            final maxScroll = _scrollController.position.maxScrollExtent;
            final currentScroll = _scrollController.offset;
            final trackWidth = MediaQuery.of(context).size.width;
            const double thumbWidth = 47.0;
            final thumbOffset = maxScroll == 0
                ? 0.0
                : (currentScroll / maxScroll) * (trackWidth - thumbWidth);

            return SizedBox(
              height: 8,
              child: Stack(
                alignment: .center,
                children: [
                  Container(
                    height: 1,
                    width: trackWidth,
                    decoration: BoxDecoration(
                      color: const Color(0xff244B3A),
                      borderRadius: .circular(2),
                    ),
                  ),

                  Positioned(
                    left: thumbOffset,
                    child: Container(
                      width: thumbWidth,
                      height: 6, // ← thicker thumb
                      decoration: BoxDecoration(
                        color: const Color(0xff244B3A),
                        borderRadius: .circular(4),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}

class _BuildDiscoveriesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff112F22),
      padding: const .only(bottom: 34),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: FittedBox(
              fit: .cover,
              clipBehavior: .hardEdge,
              child: Assets.croppedTrendingDiscoveries.image(),
            ),
          ),
          Padding(
            padding: const .symmetric(horizontal: 12),
            child: MasonryGridView.count(
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              itemCount: 8,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return const ItemCard(textMode: .randomize);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _BuildFooter extends StatelessWidget {
  final List<Location> locations = [
    Location(
      title: 'Sunway Pyramid',
      address:
          '10 Floor, Lorem Ipsum Mall, Jalan ss23 Lorem, Selangor, Malaysia',
      time: '10am - 10pm',
    ),
    Location(
      title: 'The Gardens Mall',
      address:
          '10 Floor, Lorem Ipsum Mall, Jalan ss23 Lorem, Selangor, Malaysia',
      time: '10am - 10pm',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(vertical: 32, horizontal: 21),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          const Text(
            'LOCATION',
            style: TextStyle(
              color: Color(0xff264F3D),
              fontWeight: .bold,
              fontSize: 15,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Assets.googleMap.image(height: 198, fit: .fitWidth),
          ),
          const SizedBox(height: 22),
          ListView.builder(
            itemCount: locations.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (ctx, idx) {
              return Padding(
                padding: const .only(bottom: 26),
                child: _buildAddress(locations[idx]),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAddress(Location location) {
    return Column(
      crossAxisAlignment: .start,
      mainAxisSize: .min,
      children: [
        Text(
          location.title,
          style: const TextStyle(
            fontWeight: .bold,
            fontSize: 15,
            color: Color(0xff244B3A),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Assets.iconLocationPng.image(width: 10),
            InkWell(
              child: Container(
                padding: const .only(left: 14),
                width: 250,
                child: Text(
                  location.address,
                  maxLines: 3,

                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.blue,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Assets.iconClockPng.image(width: 10),
            const SizedBox(width: 14),
            Text(
              location.time,
              style: const TextStyle(fontSize: 12, color: Color(0xff707070)),
            ),
          ],
        ),
      ],
    );
  }
}

class Location {
  final String title;
  final String address;
  final String time;

  Location({required this.title, required this.address, required this.time});
}
