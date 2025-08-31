import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/campaign_controller.dart';
import '../routes.dart';

class CampaignListPage extends StatelessWidget {
  final CampaignController ctrl = Get.put(CampaignController());

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("캠페인 매칭", style: TextStyle(color: Colors.black)),
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          bottom: const TabBar(
            labelColor: Colors.deepPurple,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: "신청"),
              Tab(text: "진행중"),
              Tab(text: "완료"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildCampaignList(),
            _buildCampaignList(),
            _buildCampaignList(),
          ],
        ),
      ),
    );
  }

  Widget _buildCampaignList() {
    return Obx(
      () => ListView.builder(
        itemCount: ctrl.campaigns.length,
        itemBuilder: (context, index) {
          final item = ctrl.campaigns[index];
          return GestureDetector(
            onTap: () {
              Get.toNamed(
                Routes.campaignDetail,
                arguments: {
                  'title': item.title,
                  // ✅ show proper description
                  'imageUrl': item.imageUrl,
                  'tags': item.tags, // ✅ pass tags separately
                },
              );
            },

            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: item.imageUrl.startsWith("http")
                          ? Image.network(
                              item.imageUrl,
                              width: Get.width * 0.25,
                              height: Get.width * 0.18,
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              item.imageUrl,
                              width: Get.width * 0.25,
                              height: Get.width * 0.18,
                              fit: BoxFit.cover,
                            ),
                    ),
                    const SizedBox(width: 12),

                    // ✅ Expanded prevents overflow
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),

                          // ✅ Chips wrap onto new lines instead of overflowing
                          Wrap(
                            spacing: 6,
                            runSpacing: -8,
                            children: item.tags
                                .map(
                                  (tag) => Chip(
                                    label: Text(
                                      tag,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    backgroundColor: Colors.deepPurple.shade50,
                                    labelStyle: const TextStyle(
                                      color: Colors.deepPurple,
                                    ),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
