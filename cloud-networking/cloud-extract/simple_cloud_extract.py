
import json
import sys

def load_terraform_json(path):
    with open(path, "r") as f:
        return json.load(f)

def extract_resources(tf_json):
    resources = tf_json["values"]["root_module"]["resources"]
    return resources

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 simple_cloud_extract.py terraform_show_output.json")
        sys.exit(1)

    json_path = sys.argv[1]
    tf_json = load_terraform_json(json_path)
    resources = extract_resources(tf_json)

    print("\n=== CLOUD EXTRACT SUMMARY ===\n")

    for r in resources:
        r_type = r["type"]
        r_name = r["name"]
        values = r["values"]

        if r_type == "google_compute_network":
            print(f"[VPC] {values['name']}")

        elif r_type == "google_compute_subnetwork":
            print(f"[SUBNET] {values['name']} | CIDR: {values['ip_cidr_range']}")

        elif r_type == "google_compute_instance":
            nic = values["network_interface"][0]
            internal_ip = nic["network_ip"]
            external_ip = "None"

            if "access_config" in nic:
                external_ip = nic["access_config"][0].get("nat_ip", "None")

            print(f"[VM] {values['name']}")
            print(f"     Internal IP: {internal_ip}")
            print(f"     External IP: {external_ip}")

    print("\n=== EXTRACTION COMPLETE ===\n")

if __name__ == "__main__":
    main()
