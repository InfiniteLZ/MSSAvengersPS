## Details

We are a consulting team helping a small warehouse with 15 employees improve its infrastructure and prepare to open more locations.

**Our pitch:** "We'll keep your orders moving, protect your inventory and customer data, and set you up to open a second warehouse without starting over."

## Roles

### Security

- Derrik
- Bryan
- Jazz

Handles access to inventory and customer data, MFA, encryption, and audit logs.

### Automation

- Austin
- Ana

Handles scripts for users, groups, shared folders, and new warehouses.

## 1. Questions for the Client

- What warehouse management software do you use, and what does it need to run?
- How long can you be down before orders stop shipping?
- Who needs to change inventory counts, and who only needs to see them?
- What barcode scanners and label printers do you use, and how do they connect?
- When might you expand, and what's the budget?

## 2. Architecture

| Piece | Setup | Why it matters to the client |
|---|---|---|
| Hosts | 2 physical Hyper-V servers | If one fails, the other can take over key work |
| Identity | 1 forest, 1 domain, 2 domain controllers (one per host), with DNS | Staff can still sign in if one fails |
| Servers | 1 file server and 1 warehouse app server | Problems stay separate |
| Recovery | Hyper-V Replica for the file and app servers, plus tested offsite backups | Replica isn't a backup, so you need both |
| Network | Servers `10.10.10.0/24`, staff `10.10.20.0/24`, guest Wi-Fi `10.10.30.0/24`, scanners and printers `10.10.40.0/24` | Guests and visiting drivers can't reach company systems |

### Groups

| Group | Employees |
|---|---|
| Owner | 1 |
| Inventory Control | 3 |
| Warehouse Floor | 6 |
| Shipping and Receiving | 3 |
| Billing | 1 |
| Office Manager | 1 |

### Security

- Least-privilege folders
- Group Policy screen locks, especially on shared floor computers
- BitLocker
- Separate admin accounts
- Access logging
- MFA for remote and cloud access

### PowerShell

- Create users from a CSV
- Disable leavers
- Report access

## 3. Rollout

1. **Plan:** confirm needs and get sign-off.
2. **Build:** hosts, domain controllers, then the file and app servers.
3. **Secure:** groups, permissions, policies, and backups.
4. **Pilot:** 2-3 staff test real tasks for a few days.
5. **Go live:** switch after the last shift, with a written plan to go back.
6. **Support:** train staff and check in after 30 days.

## 4. Expansion

- **Next:** Entra ID sync for cloud sign-in
- **Second warehouse:** new AD site, its own subnets (`10.20.x.x`), and a VPN
- **As more warehouses open:** a district office to manage them
- **Later:** move suitable servers to Azure

```text
                      cloud
                        |
                 district office
               /        |        \
     Warehouse 1   Warehouse 2   Warehouse 3
        (now)        (future)      (future)
```

## 5. Client Presentation (6 slides)

1. Problem
2. Risks
3. Simple diagram
4. Rollout
5. Cost and options
6. Decision needed

## Sample Data

All names are made up. `Manager` is the manager's username, and usernames must be unique across all locations.

### Warehouse 1 (now)

```csv
FirstName,LastName,Department,JobTitle,Office,Manager,Username
Robert,Ellis,Owner,Owner,Warehouse 1,,rellis
Karen,Mitchell,Office Manager,Office Manager,Warehouse 1,rellis,kmitchell
Priya,Shah,Inventory Control,Inventory Manager,Warehouse 1,rellis,pshah
Daniel,Brooks,Inventory Control,Inventory Specialist,Warehouse 1,pshah,dbrooks
Luis,Ortega,Inventory Control,Inventory Specialist,Warehouse 1,pshah,lortega
Emily,Carter,Warehouse Floor,Floor Lead,Warehouse 1,pshah,ecarter
Marcus,Hill,Warehouse Floor,Forklift Operator,Warehouse 1,ecarter,mhill
Nina,Alvarez,Warehouse Floor,Forklift Operator,Warehouse 1,ecarter,nalvarez
Trevor,Walsh,Warehouse Floor,Order Picker,Warehouse 1,ecarter,twalsh
Hannah,Price,Warehouse Floor,Order Picker,Warehouse 1,ecarter,hprice
Victor,Nguyen,Warehouse Floor,Packer,Warehouse 1,ecarter,vnguyen
Olivia,Bennett,Shipping and Receiving,Shipping Lead,Warehouse 1,kmitchell,obennett
Jamal,Foster,Shipping and Receiving,Shipping Clerk,Warehouse 1,obennett,jfoster
Ruth,Coleman,Shipping and Receiving,Receiving Clerk,Warehouse 1,obennett,rcoleman
Paul,Jensen,Billing,Billing Specialist,Warehouse 1,kmitchell,pjensen
```

`rellis` is the owner, so `Manager` is blank on purpose.

### District Office (future)

Run this after Warehouse 1, because the district manager reports to the owner.

```csv
FirstName,LastName,Department,JobTitle,Office,Manager,Username
Dana,Morgan,Management,District Manager,District Office,rellis,dmorgan
Grace,Kim,Safety,Safety and Compliance Manager,District Office,dmorgan,gkim
Aaron,Wells,IT,IT Manager,District Office,dmorgan,awells
Sofia,Reyes,IT,Systems Administrator,District Office,awells,sreyes
Tyler,Grant,IT,Help Desk Technician,District Office,awells,tgrant
Monica,Hayes,HR,HR Manager,District Office,dmorgan,mhayes
Ian,Cooper,Finance,Accountant,District Office,dmorgan,icooper
```
