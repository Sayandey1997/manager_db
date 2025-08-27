class GetCreateDomainResponse {
  GetCreateDomainResponse({
    this.status,
    this.msg,
    this.data,
  });

  final String? status;
  final String? msg;
  final DomainData? data;

  GetCreateDomainResponse copyWith({
    String? status,
    String? msg,
    DomainData? data,
  }) {
    return GetCreateDomainResponse(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      data: data ?? this.data,
    );
  }

  factory GetCreateDomainResponse.fromJson(Map<String, dynamic> json){
    return GetCreateDomainResponse(
      status: json["status"],
      msg: json["msg"],
      data: json["data"] == null ? null : DomainData.fromJson(json["data"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data?.toJson(),
  };

  @override
  String toString(){
    return "$status, $msg, $data, ";
  }
}

class DomainData {
  DomainData({
    this.domainName,
  });

  final String? domainName;

  DomainData copyWith({
    String? domainName,
  }) {
    return DomainData(
      domainName: domainName ?? this.domainName,
    );
  }

  factory DomainData.fromJson(Map<String, dynamic> json){
    return DomainData(
      domainName: json["domain_Name"],
    );
  }

  Map<String, dynamic> toJson() => {
    "domain_Name": domainName,

  };

  @override
  String toString(){
    return "$domainName,";
  }
}
