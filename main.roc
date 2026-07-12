app "la-auto-router"
    packages { pf: "https://github.com" }
    imports []
    provides [route_service, classify_submission, insurance_checklist] to pf

Submission : {
    service : Str,
    neighborhood : Str,
    hasPhotos : Bool,
    hasInsurance : Bool,
    frontBumper : Bool,
    sidePanel : Bool,
    rearImpact : Bool,
    warningLights : Bool,
    drivable : Bool,
}

RouteResult : {
    target : Str,
    checklist : List Str,
}

route_service : Str -> Str
route_service = \service ->
    when service is
        "Accident Repair" -> "heavy-collision-estimator"
        "Frame Straightening" -> "heavy-collision-estimator"
        "Mechanical Repairs" -> "heavy-collision-estimator"
        _ -> "express-cosmetic-estimator"

insurance_checklist : Submission -> List Str
insurance_checklist = \submission ->
    base = ["Owner contact", "Vehicle VIN", "Damage photos"]

    withInsurance =
        if submission.hasInsurance then
            List.concat base ["Claim number", "Carrier name", "Adjuster contact"]
        else
            base

    if submission.warningLights || !submission.drivable then
        List.concat withInsurance ["Tow coordination", "Structural inspection authorization"]
    else
        withInsurance

classify_submission : Submission -> RouteResult
classify_submission = \submission ->
    {
        target: route_service submission.service,
        checklist: insurance_checklist submission,
    }
