import 'package:flutter/material.dart';
import '../../../../data/models/vechicle_info_model.dart';
import '../../../../utils/constant/app_colors.dart';
import '../../../../utils/comman/my_text.dart';

class OrderDetailsVehicleCard extends StatelessWidget {
  final VehicleInfoModel vehicle;

  const OrderDetailsVehicleCard({
    super.key,
    required this.vehicle,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    const primaryColor = AppColor.redColor;

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(width * 0.04),
        border: Border.all(
          color: AppColor.greyColor.withValues(alpha: 0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: width * 0.035,
            offset: Offset(0, height * 0.006),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header Section
          Container(
            padding: EdgeInsets.all(width * 0.04),
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.03),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(width * 0.04),
                topRight: Radius.circular(width * 0.04),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(width * 0.03),
                  decoration: BoxDecoration(
                    color: primaryColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.directions_car_filled_rounded,
                    color: primaryColor,
                    size: width * 0.06,
                  ),
                ),
                SizedBox(width: width * 0.04),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyTextSansPro(
                        text: vehicle.vehicleName?.toUpperCase() ??
                            "VEHICLE INFORMATION",
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                      SizedBox(height: height * 0.005),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.02, vertical: height * 0.002),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(width * 0.01),
                        ),
                        child: MyTextSansPro(
                          text: vehicle.vehicleNumberPlate ?? "N/A",
                          fontSize: width * 0.03,
                          color: AppColor.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                // Status Badge or Brand Icon
                Icon(
                  Icons.verified_user_rounded,
                  color: Colors.green.withValues(alpha: 0.7),
                  size: width * 0.055,
                ),
              ],
            ),
          ),

          // Details Grid
          Padding(
            padding: EdgeInsets.all(width * 0.04),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildDetailItem(
                        context,
                        icon: Icons.category_outlined,
                        label: "Vehicle Type",
                        value: vehicle.vehicleType,
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        context,
                        icon: Icons.tag_rounded,
                        label: "Reg. Number",
                        value: vehicle.registrationNumber,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: height * 0.015),
                  child: Divider(
                      height: 1,
                      color: AppColor.greyColor.withValues(alpha: 0.1)),
                ),
                Row(
                  children: [
                    Expanded(
                      child: _buildDetailItem(
                        context,
                        icon: Icons.badge_outlined,
                        label: "License Info",
                        value: vehicle.licenseNumber,
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        context,
                        icon: Icons.shield_outlined,
                        label: "Insurance No",
                        value: vehicle.vehicleInsuranceNumber,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: height * 0.015),
                  child: Divider(
                      height: 1,
                      color: AppColor.greyColor.withValues(alpha: 0.1)),
                ),
                Row(
                  children: [
                    Expanded(
                      child: _buildDetailItem(
                        context,
                        icon: Icons.event_note_rounded,
                        label: "License Expiry",
                        value: vehicle.licenseExpiryDate,
                        isExpiry: true,
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        context,
                        icon: Icons.event_available_rounded,
                        label: "Insurance Expiry",
                        value: vehicle.insuranceExpiryDate,
                        isExpiry: true,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    String? value,
    bool isExpiry = false,
  }) {
    final width = MediaQuery.sizeOf(context).width;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: width * 0.045,
          color: AppColor.greyColor.withValues(alpha: 0.6),
        ),
        SizedBox(width: width * 0.025),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyTextSansPro(
                text: label,
                fontSize: width * 0.032,
                color: AppColor.greyColor,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: MediaQuery.sizeOf(context).height * 0.004),
              MyTextSansPro(
                text: value != null && value.isNotEmpty ? value : "N/A",
                fontSize: width * 0.035,
                fontWeight: FontWeight.w600,
                color: isExpiry ? AppColor.redColor : Colors.black87,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
