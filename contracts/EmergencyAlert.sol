// SPDX-License-Identifier: MIT
pragma solidity ^0.8.25;

contract EmergencyAlertRegistry {
    enum Status { Reported, Acknowledged, Responding, Resolved }

    struct Alert {
        uint256 id;
        address reporter;
        string alertType;
        string description;
        string location; // Ideally off-chain geohash or encrypted GPS
        Status status;
        uint256 timestamp;
        address responder;
    }

    uint256 private alertCounter;
    mapping(uint256 => Alert) public alerts;
    mapping(address => bool) public verifiedResponders;

    address public admin;

    event AlertReported(uint256 indexed alertId, address indexed reporter, string alertType);
    event ResponderVerified(address indexed responder);
    event StatusUpdated(uint256 indexed alertId, Status newStatus, address responder);

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    modifier onlyResponder() {
        require(verifiedResponders[msg.sender], "Not a verified responder");
        _;
    }

    constructor() {
        admin = msg.sender;
        alertCounter = 1;
    }

    function verifyResponder(address _responder) external onlyAdmin {
        verifiedResponders[_responder] = true;
        emit ResponderVerified(_responder);
    }

    function reportAlert(string memory _alertType, string memory _description, string memory _location) external {
        alerts[alertCounter] = Alert({
            id: alertCounter,
            reporter: msg.sender,
            alertType: _alertType,
            description: _description,
            location: _location,
            status: Status.Reported,
            timestamp: block.timestamp,
            responder: address(0)
        });

        emit AlertReported(alertCounter, msg.sender, _alertType);
        alertCounter++;
    }

    function updateStatus(uint256 _alertId, Status _newStatus) external onlyResponder {
        Alert storage alert = alerts[_alertId];
        require(alert.id != 0, "Alert not found");
        alert.status = _newStatus;
        alert.responder = msg.sender;

        emit StatusUpdated(_alertId, _newStatus, msg.sender);
    }

    function getAlert(uint256 _alertId) external view returns (Alert memory) {
        require(alerts[_alertId].id != 0, "Not found");
        return alerts[_alertId];
    }
}
