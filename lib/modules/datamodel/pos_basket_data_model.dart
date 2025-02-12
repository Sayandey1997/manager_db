
import 'dart:convert';

PosbasketDataModel posbasketDataModelFromJson(String str) => PosbasketDataModel.fromJson(json.decode(str));

String posbasketDataModelToJson(PosbasketDataModel data) => json.encode(data.toJson());

class PosbasketDataModel {
    List<PbDatum>? data;
    List<Count>? count;

    PosbasketDataModel({
        this.data,
        this.count,
    });

    factory PosbasketDataModel.fromJson(Map<String, dynamic> json) => PosbasketDataModel(
        data: json["data"] == null ? [] : List<PbDatum>.from(json["data"]!.map((x) => PbDatum.fromJson(x))),
        count: json["count"] == null ? [] : List<Count>.from(json["count"]!.map((x) => Count.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "count": count == null ? [] : List<dynamic>.from(count!.map((x) => x.toJson())),
    };
}

class Count {
    int? total;

    Count({
        this.total,
    });

    factory Count.fromJson(Map<String, dynamic> json) => Count(
        total: json["total"],
    );

    Map<String, dynamic> toJson() => {
        "total": total,
    };
}

class PbDatum {
   bool isselect=false;
    int? posBasketId;
    String? posBasketUniqueId;
    int? storeId;
    int? productId;
    String? posBasketOrderPlatform;
    String? posBasketOrderSource;
    String? posBasketIpAddress;
    String? posBasketOrderFrom;
    String? posTerminalId;
    String? posBasketOrderLoginUserId;
    String? posBasketOrderLoginUserName;
    DateTime? posBasketOrderDate;
    int? posBasketCustomerId;
    String? posBasketCustomerFirstName;
    String? posBasketCustomerLastName;
    String? posBasketCustomerTelephone;
    String? posBasketCustomerTelephoneVerified;
    String? posBasketCustomerTelephoneOtp;
    String? posBasketCustomerEmail;
    String? posBasketCustomerDateOfBirth;
    String? posBasketCustomerAnniversaryDate;
    int? commonCustomerAddressId;
    String? posBasketCustomerBillingAddressLine1;
    String? posBasketCustomerBillingAddressLine2;
    String? posBasketCustomerBillingCity;
    String? posBasketCustomerBillingCounty;
    String? posBasketCustomerBillingCountry;
    String? posBasketCustomerBillingPostcode;
    String? posBasketCustomerBillingLatitude;
    String? posBasketCustomerBillingLongitude;
    String? posBasketCustomerNote;
    String? posBasketComplementory;
    String? posBasketDeliveryType;
    String? posBasketDeliveryStatus;
    String? posBasketDeliveryLoginUserId;
    int? cabDriverId;
    int? dineorderDriverId;
    int? posBasketDriverOrderAccepted;
    int? dineorderDriverFeedbackId;
    String? posBasketPickupOtp;
    String? posBasketCustomerOtp;
    DateTime? posBasketDeliveryDueDate;
    String? posBasketDeliveryDate;
    String? posBasketDeliveryDistance;
    String? posBasketDeliveryDistanceBeforeDrop;
    String? posBasketSubTotal;
    String? posBasketDefaultDiscount;
    String? posBasketManualDiscount;
    int? storeCouponId;
    String? storeCouponCode;
    dynamic posBasketStoreCouponApplied;
    String? posBasketManualDiscountDispachType;
    String? posBasketPaymentAmount;
    String? posBasketPaymentLabel;
    String? posBasketDeliveryAmount;
    String? posBasketDineorderDeliveryAmount;
    String? posBasketDeliveryLabel;
    String? posBasketDefaultPriceAmount;
    String? posBasketDefaultPriceLabel;
    String? posBasketPackagingAmount;
    String? posBasketVat;
    String? posBasketServiceTax;
    String? posBasketTotalTax;
    String? posBasketMinimumAmount;
    String? posBasketMinimumLabel;
    String? posBasketTotal;
    dynamic posBasketDineorderDiscountCode;
    String? posBasketDineorderDiscount;
    String? posBasketDineorderWallet;
    String? posBasketDineorderTotal;
    String? posBasketPaymentType;
    String? posBasketPaymentStatus;
    String? posBasketPaymentApproveToken;
    String? posBasketPaymentDeclineToken;
    String? posBasketPaymentTransactionId;
    dynamic posBasketPaymentGateway;
    dynamic posBasketPaymentGatewayResponseCode;
    dynamic posBasketPaymentGatewayResponseMessage;
    String? posBasketStatus;
    String? posBasketCheckStatus;
    String? posBasketPrintStatus;
    String? posBasketChefPrintStatus;
    String? posBasketDailyId;
    String? posBasketBakeLine;
    dynamic emailSubscribed;
   dynamic smsSubscribed;
    dynamic posBasketEdited;
    String? posBasketLocation;
    int? posBasketIsAdvanced;
    String? posBasketDeliveryLatitude;
    String? posBasketDeliveryLongitude;
    int? posBasketStockSettleStatus;
    String? posBasketLocalOrderSync;
    String? posBasketOutsideOrderSource;
    dynamic posBasketOutsideOrderId;
    bool? posBasketPointApplied;
    int? posBasketPointTotal;
    String? posBasketPointLabel;
    String? posBasketPointAmount;
    String? posBasketWeatherSurchargeLabel;
    String? posBasketWeatherSurchargeAmount;
    String? posBasketTipLabel;
    String? posBasketTipAmount;
    String? posBasketDineorderServiceChargeLabel;
    String? posBasketDineorderServiceChargeAmount;
    int? posBasketPaymentSms;
    String? posBasketReasonDeleteType;
    dynamic commitedBy;
    int? isCancel;
    bool? isActive;
    bool? isDelete;
    DateTime? createdAt;
    DateTime? updatedAt;
    dynamic deletedAt;
    int? webId;
    String? desktopId;
    DateTime? webSyncTime;
    String? desktopSyncTime;

    PbDatum({
        this.posBasketId,
        this.posBasketUniqueId,
        this.storeId,
        this.productId,
        this.posBasketOrderPlatform,
        this.posBasketOrderSource,
        this.posBasketIpAddress,
        this.posBasketOrderFrom,
        this.posTerminalId,
        this.posBasketOrderLoginUserId,
        this.posBasketOrderLoginUserName,
        this.posBasketOrderDate,
        this.posBasketCustomerId,
        this.posBasketCustomerFirstName,
        this.posBasketCustomerLastName,
        this.posBasketCustomerTelephone,
        this.posBasketCustomerTelephoneVerified,
        this.posBasketCustomerTelephoneOtp,
        this.posBasketCustomerEmail,
        this.posBasketCustomerDateOfBirth,
        this.posBasketCustomerAnniversaryDate,
        this.commonCustomerAddressId,
        this.posBasketCustomerBillingAddressLine1,
        this.posBasketCustomerBillingAddressLine2,
        this.posBasketCustomerBillingCity,
        this.posBasketCustomerBillingCounty,
        this.posBasketCustomerBillingCountry,
        this.posBasketCustomerBillingPostcode,
        this.posBasketCustomerBillingLatitude,
        this.posBasketCustomerBillingLongitude,
        this.posBasketCustomerNote,
        this.posBasketComplementory,
        this.posBasketDeliveryType,
        this.posBasketDeliveryStatus,
        this.posBasketDeliveryLoginUserId,
        this.cabDriverId,
        this.dineorderDriverId,
        this.posBasketDriverOrderAccepted,
        this.dineorderDriverFeedbackId,
        this.posBasketPickupOtp,
        this.posBasketCustomerOtp,
        this.posBasketDeliveryDueDate,
        this.posBasketDeliveryDate,
        this.posBasketDeliveryDistance,
        this.posBasketDeliveryDistanceBeforeDrop,
        this.posBasketSubTotal,
        this.posBasketDefaultDiscount,
        this.posBasketManualDiscount,
        this.storeCouponId,
        this.storeCouponCode,
        this.posBasketStoreCouponApplied,
        this.posBasketManualDiscountDispachType,
        this.posBasketPaymentAmount,
        this.posBasketPaymentLabel,
        this.posBasketDeliveryAmount,
        this.posBasketDineorderDeliveryAmount,
        this.posBasketDeliveryLabel,
        this.posBasketDefaultPriceAmount,
        this.posBasketDefaultPriceLabel,
        this.posBasketPackagingAmount,
        this.posBasketVat,
        this.posBasketServiceTax,
        this.posBasketTotalTax,
        this.posBasketMinimumAmount,
        this.posBasketMinimumLabel,
        this.posBasketTotal,
        this.posBasketDineorderDiscountCode,
        this.posBasketDineorderDiscount,
        this.posBasketDineorderWallet,
        this.posBasketDineorderTotal,
        this.posBasketPaymentType,
        this.posBasketPaymentStatus,
        this.posBasketPaymentApproveToken,
        this.posBasketPaymentDeclineToken,
        this.posBasketPaymentTransactionId,
        this.posBasketPaymentGateway,
        this.posBasketPaymentGatewayResponseCode,
        this.posBasketPaymentGatewayResponseMessage,
        this.posBasketStatus,
        this.posBasketCheckStatus,
        this.posBasketPrintStatus,
        this.posBasketChefPrintStatus,
        this.posBasketDailyId,
        this.posBasketBakeLine,
        this.emailSubscribed,
        this.smsSubscribed,
        this.posBasketEdited,
        this.posBasketLocation,
        this.posBasketIsAdvanced,
        this.posBasketDeliveryLatitude,
        this.posBasketDeliveryLongitude,
        this.posBasketStockSettleStatus,
        this.posBasketLocalOrderSync,
        this.posBasketOutsideOrderSource,
        this.posBasketOutsideOrderId,
        this.posBasketPointApplied,
        this.posBasketPointTotal,
        this.posBasketPointLabel,
        this.posBasketPointAmount,
        this.posBasketWeatherSurchargeLabel,
        this.posBasketWeatherSurchargeAmount,
        this.posBasketTipLabel,
        this.posBasketTipAmount,
        this.posBasketDineorderServiceChargeLabel,
        this.posBasketDineorderServiceChargeAmount,
        this.posBasketPaymentSms,
        this.posBasketReasonDeleteType,
        this.commitedBy,
        this.isCancel,
        this.isActive,
        this.isDelete,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.webId,
        this.desktopId,
        this.webSyncTime,
        this.desktopSyncTime,
    });

    factory PbDatum.fromJson(Map<String, dynamic> json) => PbDatum(
        posBasketId: json["pos_basket_Id"],
        posBasketUniqueId: json["pos_basket_Unique_Id"],
        storeId: json["store_Id"],
        productId: json["product_Id"],
        posBasketOrderPlatform: json["pos_basket_Order_Platform"],
        posBasketOrderSource: json["pos_basket_Order_Source"],
        posBasketIpAddress: json["pos_basket_Ip_Address"],
        posBasketOrderFrom: json["pos_basket_Order_From"],
        posTerminalId: json["pos_terminal_Id"],
        posBasketOrderLoginUserId: json["pos_basket_Order_login_user_ID"],
        posBasketOrderLoginUserName: json["pos_basket_Order_login_user_Name"],
        posBasketOrderDate: json["pos_basket_Order_Date"] == null ? null : DateTime.parse(json["pos_basket_Order_Date"]),
        posBasketCustomerId: json["pos_basket_Customer_Id"],
        posBasketCustomerFirstName: json["pos_basket_Customer_First_Name"],
        posBasketCustomerLastName: json["pos_basket_Customer_Last_Name"],
        posBasketCustomerTelephone: json["pos_basket_Customer_Telephone"],
        posBasketCustomerTelephoneVerified: json["pos_basket_Customer_Telephone_Verified"],
        posBasketCustomerTelephoneOtp: json["pos_basket_Customer_Telephone_Otp"],
        posBasketCustomerEmail: json["pos_basket_Customer_Email"],
        posBasketCustomerDateOfBirth: json["pos_basket_Customer_Date_of_Birth"],
        posBasketCustomerAnniversaryDate: json["pos_basket_Customer_Anniversary_Date"],
        commonCustomerAddressId: json["common_customer_address_Id"],
        posBasketCustomerBillingAddressLine1: json["pos_basket_Customer_Billing_Address_Line_1"],
        posBasketCustomerBillingAddressLine2: json["pos_basket_Customer_Billing_Address_Line_2"],
        posBasketCustomerBillingCity: json["pos_basket_Customer_Billing_City"],
        posBasketCustomerBillingCounty: json["pos_basket_Customer_Billing_County"],
        posBasketCustomerBillingCountry: json["pos_basket_Customer_Billing_Country"],
        posBasketCustomerBillingPostcode: json["pos_basket_Customer_Billing_Postcode"],
        posBasketCustomerBillingLatitude: json["pos_basket_Customer_Billing_Latitude"],
        posBasketCustomerBillingLongitude: json["pos_basket_Customer_Billing_Longitude"],
        posBasketCustomerNote: json["pos_basket_Customer_Note"],
        posBasketComplementory: json["pos_basket_Complementory"],
        posBasketDeliveryType: json["pos_basket_Delivery_Type"],
        posBasketDeliveryStatus: json["pos_basket_Delivery_Status"],
        posBasketDeliveryLoginUserId: json["pos_basket_Delivery_login_user_ID"],
        cabDriverId: json["cab_driver_Id"],
        dineorderDriverId: json["dineorder_driver_Id"],
        posBasketDriverOrderAccepted: json["pos_basket_Driver_Order_Accepted"],
        dineorderDriverFeedbackId: json["dineorder_driver_feedback_Id"],
        posBasketPickupOtp: json["pos_basket_Pickup_Otp"],
        posBasketCustomerOtp: json["pos_basket_Customer_Otp"],
        posBasketDeliveryDueDate: json["pos_basket_Delivery_Due_Date"] == null ? null : DateTime.parse(json["pos_basket_Delivery_Due_Date"]),
        posBasketDeliveryDate: json["pos_basket_Delivery_Date"],
        posBasketDeliveryDistance: json["pos_basket_Delivery_Distance"],
        posBasketDeliveryDistanceBeforeDrop: json["pos_basket_Delivery_Distance_Before_Drop"],
        posBasketSubTotal: json["pos_basket_Sub_Total"],
        posBasketDefaultDiscount: json["pos_basket_Default_Discount"],
        posBasketManualDiscount: json["pos_basket_Manual_Discount"],
        storeCouponId: json["store_coupon_Id"],
        storeCouponCode: json["store_coupon_Code"],
        posBasketStoreCouponApplied: json["pos_basket_Store_Coupon_Applied"],
        posBasketManualDiscountDispachType: json["pos_basket_Manual_Discount_Dispach_Type"],
        posBasketPaymentAmount: json["pos_basket_Payment_Amount"],
        posBasketPaymentLabel: json["pos_basket_Payment_Label"],
        posBasketDeliveryAmount: json["pos_basket_Delivery_Amount"],
        posBasketDineorderDeliveryAmount: json["pos_basket_Dineorder_Delivery_Amount"],
        posBasketDeliveryLabel: json["pos_basket_Delivery_Label"],
        posBasketDefaultPriceAmount: json["pos_basket_Default_Price_Amount"],
        posBasketDefaultPriceLabel: json["pos_basket_Default_Price_Label"],
        posBasketPackagingAmount: json["pos_basket_Packaging_Amount"],
        posBasketVat: json["pos_basket_Vat"],
        posBasketServiceTax: json["pos_basket_Service_Tax"],
        posBasketTotalTax: json["pos_basket_Total_Tax"],
        posBasketMinimumAmount: json["pos_basket_Minimum_Amount"],
        posBasketMinimumLabel: json["pos_basket_Minimum_Label"],
        posBasketTotal: json["pos_basket_Total"],
        posBasketDineorderDiscountCode: json["pos_basket_Dineorder_Discount_Code"],
        posBasketDineorderDiscount: json["pos_basket_Dineorder_Discount"],
        posBasketDineorderWallet: json["pos_basket_Dineorder_Wallet"],
        posBasketDineorderTotal: json["pos_basket_Dineorder_Total"],
        posBasketPaymentType: json["pos_basket_Payment_Type"],
        posBasketPaymentStatus: json["pos_basket_Payment_Status"],
        posBasketPaymentApproveToken: json["pos_basket_Payment_Approve_Token"],
        posBasketPaymentDeclineToken: json["pos_basket_Payment_Decline_Token"],
        posBasketPaymentTransactionId: json["pos_basket_Payment_Transaction_Id"],
        posBasketPaymentGateway: json["pos_basket_Payment_Gateway"],
        posBasketPaymentGatewayResponseCode: json["pos_basket_Payment_Gateway_Response_Code"],
        posBasketPaymentGatewayResponseMessage: json["pos_basket_Payment_Gateway_Response_Message"],
        posBasketStatus: json["pos_basket_Status"],
        posBasketCheckStatus: json["pos_basket_Check_Status"],
        posBasketPrintStatus: json["pos_basket_Print_Status"],
        posBasketChefPrintStatus: json["pos_basket_Chef_Print_Status"],
        posBasketDailyId: json["pos_basket_Daily_Id"],
        posBasketBakeLine: json["pos_basket_BakeLine"],
        emailSubscribed: json["email_subscribed"],
        smsSubscribed: json["sms_subscribed"],
        posBasketEdited: json["pos_basket_Edited"],
        posBasketLocation: json["pos_basket_Location"],
        posBasketIsAdvanced: json["pos_basket_Is_Advanced"],
        posBasketDeliveryLatitude: json["pos_basket_Delivery_Latitude"],
        posBasketDeliveryLongitude: json["pos_basket_Delivery_Longitude"],
        posBasketStockSettleStatus: json["pos_basket_Stock_Settle_Status"],
        posBasketLocalOrderSync: json["pos_basket_Local_Order_Sync"],
        posBasketOutsideOrderSource: json["pos_basket_Outside_Order_Source"],
        posBasketOutsideOrderId: json["pos_basket_Outside_Order_Id"],
        posBasketPointApplied: json["pos_basket_Point_Applied"],
        posBasketPointTotal: json["pos_basket_Point_Total"],
        posBasketPointLabel: json["pos_basket_Point_Label"],
        posBasketPointAmount: json["pos_basket_Point_Amount"],
        posBasketWeatherSurchargeLabel: json["pos_basket_Weather_Surcharge_Label"],
        posBasketWeatherSurchargeAmount: json["pos_basket_Weather_Surcharge_Amount"],
        posBasketTipLabel: json["pos_basket_Tip_Label"],
        posBasketTipAmount: json["pos_basket_Tip_Amount"],
        posBasketDineorderServiceChargeLabel: json["pos_basket_Dineorder_Service_Charge_Label"],
        posBasketDineorderServiceChargeAmount: json["pos_basket_Dineorder_Service_Charge_Amount"],
        posBasketPaymentSms: json["pos_basket_Payment_Sms"],
        posBasketReasonDeleteType: json["pos_basket_reason_delete_type"],
        commitedBy: json["commited_by"],
        isCancel: json["is_cancel"],
        isActive: json["is_active"],
        isDelete: json["is_delete"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        webId: json["web_Id"],
        desktopId: json["desktop_Id"],
        webSyncTime: json["web_Sync_Time"] == null ? null : DateTime.parse(json["web_Sync_Time"]),
        desktopSyncTime: json["desktop_Sync_Time"],
    );

    Map<String, dynamic> toJson() => {
        "pos_basket_Id": posBasketId,
        "pos_basket_Unique_Id": posBasketUniqueId,
        "store_Id": storeId,
        "product_Id": productId,
        "pos_basket_Order_Platform": posBasketOrderPlatform,
        "pos_basket_Order_Source": posBasketOrderSource,
        "pos_basket_Ip_Address": posBasketIpAddress,
        "pos_basket_Order_From": posBasketOrderFrom,
        "pos_terminal_Id": posTerminalId,
        "pos_basket_Order_login_user_ID": posBasketOrderLoginUserId,
        "pos_basket_Order_login_user_Name": posBasketOrderLoginUserName,
        "pos_basket_Order_Date": posBasketOrderDate?.toIso8601String(),
        "pos_basket_Customer_Id": posBasketCustomerId,
        "pos_basket_Customer_First_Name": posBasketCustomerFirstName,
        "pos_basket_Customer_Last_Name": posBasketCustomerLastName,
        "pos_basket_Customer_Telephone": posBasketCustomerTelephone,
        "pos_basket_Customer_Telephone_Verified": posBasketCustomerTelephoneVerified,
        "pos_basket_Customer_Telephone_Otp": posBasketCustomerTelephoneOtp,
        "pos_basket_Customer_Email": posBasketCustomerEmail,
        "pos_basket_Customer_Date_of_Birth": posBasketCustomerDateOfBirth,
        "pos_basket_Customer_Anniversary_Date": posBasketCustomerAnniversaryDate,
        "common_customer_address_Id": commonCustomerAddressId,
        "pos_basket_Customer_Billing_Address_Line_1": posBasketCustomerBillingAddressLine1,
        "pos_basket_Customer_Billing_Address_Line_2": posBasketCustomerBillingAddressLine2,
        "pos_basket_Customer_Billing_City": posBasketCustomerBillingCity,
        "pos_basket_Customer_Billing_County": posBasketCustomerBillingCounty,
        "pos_basket_Customer_Billing_Country": posBasketCustomerBillingCountry,
        "pos_basket_Customer_Billing_Postcode": posBasketCustomerBillingPostcode,
        "pos_basket_Customer_Billing_Latitude": posBasketCustomerBillingLatitude,
        "pos_basket_Customer_Billing_Longitude": posBasketCustomerBillingLongitude,
        "pos_basket_Customer_Note": posBasketCustomerNote,
        "pos_basket_Complementory": posBasketComplementory,
        "pos_basket_Delivery_Type": posBasketDeliveryType,
        "pos_basket_Delivery_Status": posBasketDeliveryStatus,
        "pos_basket_Delivery_login_user_ID": posBasketDeliveryLoginUserId,
        "cab_driver_Id": cabDriverId,
        "dineorder_driver_Id": dineorderDriverId,
        "pos_basket_Driver_Order_Accepted": posBasketDriverOrderAccepted,
        "dineorder_driver_feedback_Id": dineorderDriverFeedbackId,
        "pos_basket_Pickup_Otp": posBasketPickupOtp,
        "pos_basket_Customer_Otp": posBasketCustomerOtp,
        "pos_basket_Delivery_Due_Date": posBasketDeliveryDueDate?.toIso8601String(),
        "pos_basket_Delivery_Date": posBasketDeliveryDate,
        "pos_basket_Delivery_Distance": posBasketDeliveryDistance,
        "pos_basket_Delivery_Distance_Before_Drop": posBasketDeliveryDistanceBeforeDrop,
        "pos_basket_Sub_Total": posBasketSubTotal,
        "pos_basket_Default_Discount": posBasketDefaultDiscount,
        "pos_basket_Manual_Discount": posBasketManualDiscount,
        "store_coupon_Id": storeCouponId,
        "store_coupon_Code": storeCouponCode,
        "pos_basket_Store_Coupon_Applied": posBasketStoreCouponApplied,
        "pos_basket_Manual_Discount_Dispach_Type": posBasketManualDiscountDispachType,
        "pos_basket_Payment_Amount": posBasketPaymentAmount,
        "pos_basket_Payment_Label": posBasketPaymentLabel,
        "pos_basket_Delivery_Amount": posBasketDeliveryAmount,
        "pos_basket_Dineorder_Delivery_Amount": posBasketDineorderDeliveryAmount,
        "pos_basket_Delivery_Label": posBasketDeliveryLabel,
        "pos_basket_Default_Price_Amount": posBasketDefaultPriceAmount,
        "pos_basket_Default_Price_Label": posBasketDefaultPriceLabel,
        "pos_basket_Packaging_Amount": posBasketPackagingAmount,
        "pos_basket_Vat": posBasketVat,
        "pos_basket_Service_Tax": posBasketServiceTax,
        "pos_basket_Total_Tax": posBasketTotalTax,
        "pos_basket_Minimum_Amount": posBasketMinimumAmount,
        "pos_basket_Minimum_Label": posBasketMinimumLabel,
        "pos_basket_Total": posBasketTotal,
        "pos_basket_Dineorder_Discount_Code": posBasketDineorderDiscountCode,
        "pos_basket_Dineorder_Discount": posBasketDineorderDiscount,
        "pos_basket_Dineorder_Wallet": posBasketDineorderWallet,
        "pos_basket_Dineorder_Total": posBasketDineorderTotal,
        "pos_basket_Payment_Type": posBasketPaymentType,
        "pos_basket_Payment_Status": posBasketPaymentStatus,
        "pos_basket_Payment_Approve_Token": posBasketPaymentApproveToken,
        "pos_basket_Payment_Decline_Token": posBasketPaymentDeclineToken,
        "pos_basket_Payment_Transaction_Id": posBasketPaymentTransactionId,
        "pos_basket_Payment_Gateway": posBasketPaymentGateway,
        "pos_basket_Payment_Gateway_Response_Code": posBasketPaymentGatewayResponseCode,
        "pos_basket_Payment_Gateway_Response_Message": posBasketPaymentGatewayResponseMessage,
        "pos_basket_Status": posBasketStatus,
        "pos_basket_Check_Status": posBasketCheckStatus,
        "pos_basket_Print_Status": posBasketPrintStatus,
        "pos_basket_Chef_Print_Status": posBasketChefPrintStatus,
        "pos_basket_Daily_Id": posBasketDailyId,
        "pos_basket_BakeLine": posBasketBakeLine,
        "email_subscribed": emailSubscribed,
        "sms_subscribed": smsSubscribed,
        "pos_basket_Edited": posBasketEdited,
        "pos_basket_Location": posBasketLocation,
        "pos_basket_Is_Advanced": posBasketIsAdvanced,
        "pos_basket_Delivery_Latitude": posBasketDeliveryLatitude,
        "pos_basket_Delivery_Longitude": posBasketDeliveryLongitude,
        "pos_basket_Stock_Settle_Status": posBasketStockSettleStatus,
        "pos_basket_Local_Order_Sync": posBasketLocalOrderSync,
        "pos_basket_Outside_Order_Source": posBasketOutsideOrderSource,
        "pos_basket_Outside_Order_Id": posBasketOutsideOrderId,
        "pos_basket_Point_Applied": posBasketPointApplied,
        "pos_basket_Point_Total": posBasketPointTotal,
        "pos_basket_Point_Label": posBasketPointLabel,
        "pos_basket_Point_Amount": posBasketPointAmount,
        "pos_basket_Weather_Surcharge_Label": posBasketWeatherSurchargeLabel,
        "pos_basket_Weather_Surcharge_Amount": posBasketWeatherSurchargeAmount,
        "pos_basket_Tip_Label": posBasketTipLabel,
        "pos_basket_Tip_Amount": posBasketTipAmount,
        "pos_basket_Dineorder_Service_Charge_Label": posBasketDineorderServiceChargeLabel,
        "pos_basket_Dineorder_Service_Charge_Amount": posBasketDineorderServiceChargeAmount,
        "pos_basket_Payment_Sms": posBasketPaymentSms,
        "pos_basket_reason_delete_type": posBasketReasonDeleteType,
        "commited_by": commitedBy,
        "is_cancel": isCancel,
        "is_active": isActive,
        "is_delete": isDelete,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
        "web_Id": webId,
        "desktop_Id": desktopId,
        "web_Sync_Time": webSyncTime?.toIso8601String(),
        "desktop_Sync_Time": desktopSyncTime,
    };
}
