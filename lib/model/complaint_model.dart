class ComplaintModel {
  List<Data>? data;

  ComplaintModel({this.data});

  ComplaintModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? name;
  String? workflowState;

  Data({this.name, this.workflowState});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    workflowState = json['workflow_state'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['workflow_state'] = workflowState;
    return data;
  }
}
