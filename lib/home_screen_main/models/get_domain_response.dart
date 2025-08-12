// Workspace Domain part
class GetDomainResponse {
  GetDomainResponse({
    this.status,
    this.msg,
    this.domain,
  });

  final String? status;
  final String? msg;
  final List<AddDomain>? domain;

  GetDomainResponse copyWith({
    String? status,
    String? msg,
    List<AddDomain>? domain,
  }) {
    return GetDomainResponse(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      domain: domain ?? this.domain,
    );
  }

  factory GetDomainResponse.fromJson(Map<String, dynamic> json){
    return GetDomainResponse(
      status: json["status"],
      msg: json["msg"],
      domain: json["data"] == null ? [] : List<AddDomain>.from(json["data"]!.map((x) => AddDomain.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "domian": domain!.map((x) => x.toJson()).toList(),
  };

  @override
  String toString(){
    return "$status, $msg, $domain,";
  }
}

class AddDomain {
  String? domainName;

  AddDomain({
    this.domainName,
  });

  factory AddDomain.fromJson(Map<String, dynamic> json) => AddDomain(
    domainName: json["domain_Name"],
  );

  Map<String, dynamic> toJson() => {
    "domain_Name": domainName,
  };
}