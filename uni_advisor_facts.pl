% =============================================================
%  UNIVERSITY DEGREE ELIGIBILITY EXPERT SYSTEM
%  FACTS FILE
% =============================================================

stream_no(1, physical_science).
stream_no(2, bio_science).
stream_no(3, commerce).
stream_no(4, arts).
district_no(1, colombo).
district_no(2, gampaha).
district_no(3, kalutara).
district_no(4, kandy).
district_no(5, matale).
district_no(6, nuwara_eliya).
district_no(7, galle).
district_no(8, matara).
district_no(9, hambantota).
district_no(10, jaffna).
district_no(11, kilinochchi).
district_no(12, mannar).
district_no(13, vavuniya).
district_no(14, mullaitivu).
district_no(15, batticaloa).
district_no(16, ampara).
district_no(17, trincomalee).
district_no(18, kurunegala).
district_no(19, puttalam).
district_no(20, anuradhapura).
district_no(21, polonnaruwa).
district_no(22, badulla).
district_no(23, monaragala).
district_no(24, ratnapura).
district_no(25, kegalle).
interest_no(1, medicine).
interest_no(2, engineering).
interest_no(3, it).
interest_no(4, management).
interest_no(5, law).
interest_no(6, science).
interest_no(7, arts).
interest_no(8, any).
university(uoc, 'University of Colombo').
university(uop, 'University of Peradeniya').
university(usj, 'University of Sri Jayewardenepura').
university(uok, 'University of Kelaniya').
university(uom, 'University of Moratuwa').
university(ruh, 'University of Ruhuna').
university(uoj, 'University of Jaffna').
university(rusl, 'Rajarata University of Sri Lanka').
university(susl, 'Sabaragamuwa University of Sri Lanka').
university(wusl, 'Wayamba University of Sri Lanka').
degree_id(1, mbbs).
degree_id(2, bpharm_col).
degree_id(3, nursing_col).
degree_id(4, phys_col).
degree_id(5, cs_col).
degree_id(6, econ_col).
degree_id(7, llb_col).
degree_id(8, mgmt_col).
degree_id(9, arts_col).
degree_id(10, bds).
degree_id(11, bvsc).
degree_id(12, med_per).
degree_id(13, eng_per).
degree_id(14, agri_per).
degree_id(15, sci_per).
degree_id(16, arts_per).
degree_id(17, dental_per).
degree_id(18, bba).
degree_id(19, acc).
degree_id(20, med_sjp).
degree_id(21, eng_sjp).
degree_id(22, sci_sjp).
degree_id(23, mgmt_sjp).
degree_id(24, ba_kel).
degree_id(25, med_kel).
degree_id(26, sci_kel).
degree_id(27, comp_kel).
degree_id(28, comm_kel).
degree_id(29, eng).
degree_id(30, aie).
degree_id(31, arch).
degree_id(32, it_mor).
degree_id(33, itm_mor).
degree_id(34, design_mor).
degree_id(35, med_ruh).
degree_id(36, eng_ruh).
degree_id(37, sci_ruh).
degree_id(38, agri_ruh).
degree_id(39, mgmt_ruh).
degree_id(40, arts_ruh).
degree_id(41, med_jaf).
degree_id(42, sci_jaf).
degree_id(43, arts_jaf).
degree_id(44, mgmt_jaf).
degree_id(45, agri_jaf).
degree_id(46, med_raj).
degree_id(47, mgmt_raj).
degree_id(48, sci_raj).
degree_id(49, ss_raj).
degree_id(50, agri_raj).
degree_id(51, mgmt_sab).
degree_id(52, sci_sab).
degree_id(53, ss_sab).
degree_id(54, geo_sab).
degree_id(55, sci_way).
degree_id(56, agri_way).
degree_id(57, mgmt_way).
degree(mbbs, 'Medicine (MBBS)', uoc, [bio_science], medicine).
degree(bpharm_col, 'Pharmacy (B.Pharm)', uoc, [bio_science], medicine).
degree(nursing_col, 'Nursing (BSc)', uoc, [bio_science], medicine).
degree(phys_col, 'Physical Science (BSc)', uoc, [physical_science], science).
degree(cs_col, 'Computer Science (BSc)', uoc, [physical_science], it).
degree(econ_col, 'Economics (BA)', uoc, [commerce], management).
degree(llb_col, 'Law (LLB)', uoc, [arts], law).
degree(mgmt_col, 'Management (BBA)', uoc, [commerce], management).
degree(arts_col, 'Arts (BA General)', uoc, [arts], arts).
degree(bds, 'Dental Surgery (BDS)', uop, [bio_science], medicine).
degree(bvsc, 'Veterinary Science (BVSc)', uop, [bio_science], medicine).
degree(med_per, 'Medicine (MBBS)', uop, [bio_science], medicine).
degree(eng_per, 'Engineering (BSc Eng)', uop, [physical_science], engineering).
degree(agri_per, 'Agriculture (BSc Agri)', uop, [bio_science], science).
degree(sci_per, 'Science (BSc)', uop, [physical_science], science).
degree(arts_per, 'Arts (BA)', uop, [arts], arts).
degree(dental_per, 'Allied Health (BSc)', uop, [bio_science], medicine).
degree(bba, 'Business Admin (BBA)', usj, [commerce], management).
degree(acc, 'Accountancy (B.Sc)', usj, [commerce], management).
degree(med_sjp, 'Medicine (MBBS)', usj, [bio_science], medicine).
degree(eng_sjp, 'Engineering (BSc Eng)', usj, [physical_science], engineering).
degree(sci_sjp, 'Applied Science (BSc)', usj, [physical_science], science).
degree(mgmt_sjp, 'Management Studies (B.Sc)', usj, [commerce], management).
degree(ba_kel, 'Arts (BA General)', uok, [arts], arts).
degree(med_kel, 'Medicine (MBBS)', uok, [bio_science], medicine).
degree(sci_kel, 'Science (BSc)', uok, [physical_science], science).
degree(comp_kel, 'Computing (BSc)', uok, [physical_science], it).
degree(comm_kel, 'Commerce (B.Com)', uok, [commerce], management).
degree(eng, 'Engineering (BSc Eng)', uom, [physical_science], engineering).
degree(aie, 'Artificial Intelligence', uom, [physical_science], it).
degree(arch, 'Architecture (B.Arch)', uom, [physical_science], engineering).
degree(it_mor, 'Information Technology (BSc IT)', uom, [physical_science, bio_science], it).
degree(itm_mor, 'IT & Management (BSc)', uom, [physical_science, commerce], it).
degree(design_mor, 'Design (BDes)', uom, [physical_science, arts], arts).
degree(med_ruh, 'Medicine (MBBS)', ruh, [bio_science], medicine).
degree(eng_ruh, 'Engineering (BSc Eng)', ruh, [physical_science], engineering).
degree(sci_ruh, 'Science (BSc)', ruh, [physical_science], science).
degree(agri_ruh, 'Agriculture (BSc Agri)', ruh, [bio_science], science).
degree(mgmt_ruh, 'Management (B.Com)', ruh, [commerce], management).
degree(arts_ruh, 'Arts (BA)', ruh, [arts], arts).
degree(med_jaf, 'Medicine (MBBS)', uoj, [bio_science], medicine).
degree(sci_jaf, 'Science (BSc)', uoj, [physical_science], science).
degree(arts_jaf, 'Arts (BA)', uoj, [arts], arts).
degree(mgmt_jaf, 'Management (B.Com)', uoj, [commerce], management).
degree(agri_jaf, 'Agriculture (BSc Agri)', uoj, [bio_science], science).
degree(med_raj, 'Medicine (MBBS)', rusl, [bio_science], medicine).
degree(mgmt_raj, 'Management Studies (B.Sc)', rusl, [commerce], management).
degree(sci_raj, 'Applied Sciences (BSc)', rusl, [physical_science], science).
degree(ss_raj, 'Social Sciences (BA)', rusl, [arts], arts).
degree(agri_raj, 'Agriculture (BSc)', rusl, [bio_science], science).
degree(mgmt_sab, 'Management Studies (B.Sc)', susl, [commerce], management).
degree(sci_sab, 'Applied Sciences (BSc)', susl, [physical_science], science).
degree(ss_sab, 'Social Sciences (BA)', susl, [arts], arts).
degree(geo_sab, 'Geomatics (BSc)', susl, [physical_science], science).
degree(sci_way, 'Applied Sciences (BSc)', wusl, [physical_science], science).
degree(agri_way, 'Agriculture (BSc Agri)', wusl, [bio_science], science).
degree(mgmt_way, 'Business Studies (B.Sc)', wusl, [commerce], management).

% --- EXPLICIT CUTOFF FACTS (1425 generated items) ---
cutoff(mbbs, colombo, 1.92).
cutoff(mbbs, gampaha, 1.92).
cutoff(mbbs, kalutara, 1.88).
cutoff(mbbs, kandy, 1.88).
cutoff(mbbs, matale, 1.84).
cutoff(mbbs, nuwara_eliya, 1.84).
cutoff(mbbs, galle, 1.88).
cutoff(mbbs, matara, 1.84).
cutoff(mbbs, hambantota, 1.80).
cutoff(mbbs, jaffna, 1.80).
cutoff(mbbs, kilinochchi, 1.76).
cutoff(mbbs, mannar, 1.76).
cutoff(mbbs, vavuniya, 1.76).
cutoff(mbbs, mullaitivu, 1.76).
cutoff(mbbs, batticaloa, 1.80).
cutoff(mbbs, ampara, 1.80).
cutoff(mbbs, trincomalee, 1.80).
cutoff(mbbs, kurunegala, 1.88).
cutoff(mbbs, puttalam, 1.84).
cutoff(mbbs, anuradhapura, 1.84).
cutoff(mbbs, polonnaruwa, 1.80).
cutoff(mbbs, badulla, 1.84).
cutoff(mbbs, monaragala, 1.80).
cutoff(mbbs, ratnapura, 1.84).
cutoff(mbbs, kegalle, 1.84).
cutoff(bpharm_col, colombo, 1.60).
cutoff(bpharm_col, gampaha, 1.60).
cutoff(bpharm_col, kalutara, 1.56).
cutoff(bpharm_col, kandy, 1.56).
cutoff(bpharm_col, matale, 1.52).
cutoff(bpharm_col, nuwara_eliya, 1.52).
cutoff(bpharm_col, galle, 1.56).
cutoff(bpharm_col, matara, 1.52).
cutoff(bpharm_col, hambantota, 1.48).
cutoff(bpharm_col, jaffna, 1.48).
cutoff(bpharm_col, kilinochchi, 1.44).
cutoff(bpharm_col, mannar, 1.44).
cutoff(bpharm_col, vavuniya, 1.44).
cutoff(bpharm_col, mullaitivu, 1.44).
cutoff(bpharm_col, batticaloa, 1.48).
cutoff(bpharm_col, ampara, 1.48).
cutoff(bpharm_col, trincomalee, 1.48).
cutoff(bpharm_col, kurunegala, 1.56).
cutoff(bpharm_col, puttalam, 1.52).
cutoff(bpharm_col, anuradhapura, 1.52).
cutoff(bpharm_col, polonnaruwa, 1.48).
cutoff(bpharm_col, badulla, 1.52).
cutoff(bpharm_col, monaragala, 1.48).
cutoff(bpharm_col, ratnapura, 1.52).
cutoff(bpharm_col, kegalle, 1.52).
cutoff(nursing_col, colombo, 1.20).
cutoff(nursing_col, gampaha, 1.20).
cutoff(nursing_col, kalutara, 1.16).
cutoff(nursing_col, kandy, 1.16).
cutoff(nursing_col, matale, 1.12).
cutoff(nursing_col, nuwara_eliya, 1.12).
cutoff(nursing_col, galle, 1.16).
cutoff(nursing_col, matara, 1.12).
cutoff(nursing_col, hambantota, 1.08).
cutoff(nursing_col, jaffna, 1.08).
cutoff(nursing_col, kilinochchi, 1.04).
cutoff(nursing_col, mannar, 1.04).
cutoff(nursing_col, vavuniya, 1.04).
cutoff(nursing_col, mullaitivu, 1.04).
cutoff(nursing_col, batticaloa, 1.08).
cutoff(nursing_col, ampara, 1.08).
cutoff(nursing_col, trincomalee, 1.08).
cutoff(nursing_col, kurunegala, 1.16).
cutoff(nursing_col, puttalam, 1.12).
cutoff(nursing_col, anuradhapura, 1.12).
cutoff(nursing_col, polonnaruwa, 1.08).
cutoff(nursing_col, badulla, 1.12).
cutoff(nursing_col, monaragala, 1.08).
cutoff(nursing_col, ratnapura, 1.12).
cutoff(nursing_col, kegalle, 1.12).
cutoff(phys_col, colombo, 1.05).
cutoff(phys_col, gampaha, 1.05).
cutoff(phys_col, kalutara, 1.01).
cutoff(phys_col, kandy, 1.01).
cutoff(phys_col, matale, 0.97).
cutoff(phys_col, nuwara_eliya, 0.97).
cutoff(phys_col, galle, 1.01).
cutoff(phys_col, matara, 0.97).
cutoff(phys_col, hambantota, 0.93).
cutoff(phys_col, jaffna, 0.93).
cutoff(phys_col, kilinochchi, 0.89).
cutoff(phys_col, mannar, 0.89).
cutoff(phys_col, vavuniya, 0.89).
cutoff(phys_col, mullaitivu, 0.89).
cutoff(phys_col, batticaloa, 0.93).
cutoff(phys_col, ampara, 0.93).
cutoff(phys_col, trincomalee, 0.93).
cutoff(phys_col, kurunegala, 1.01).
cutoff(phys_col, puttalam, 0.97).
cutoff(phys_col, anuradhapura, 0.97).
cutoff(phys_col, polonnaruwa, 0.93).
cutoff(phys_col, badulla, 0.97).
cutoff(phys_col, monaragala, 0.93).
cutoff(phys_col, ratnapura, 0.97).
cutoff(phys_col, kegalle, 0.97).
cutoff(cs_col, colombo, 1.70).
cutoff(cs_col, gampaha, 1.70).
cutoff(cs_col, kalutara, 1.66).
cutoff(cs_col, kandy, 1.66).
cutoff(cs_col, matale, 1.62).
cutoff(cs_col, nuwara_eliya, 1.62).
cutoff(cs_col, galle, 1.66).
cutoff(cs_col, matara, 1.62).
cutoff(cs_col, hambantota, 1.58).
cutoff(cs_col, jaffna, 1.58).
cutoff(cs_col, kilinochchi, 1.54).
cutoff(cs_col, mannar, 1.54).
cutoff(cs_col, vavuniya, 1.54).
cutoff(cs_col, mullaitivu, 1.54).
cutoff(cs_col, batticaloa, 1.58).
cutoff(cs_col, ampara, 1.58).
cutoff(cs_col, trincomalee, 1.58).
cutoff(cs_col, kurunegala, 1.66).
cutoff(cs_col, puttalam, 1.62).
cutoff(cs_col, anuradhapura, 1.62).
cutoff(cs_col, polonnaruwa, 1.58).
cutoff(cs_col, badulla, 1.62).
cutoff(cs_col, monaragala, 1.58).
cutoff(cs_col, ratnapura, 1.62).
cutoff(cs_col, kegalle, 1.62).
cutoff(econ_col, colombo, 1.10).
cutoff(econ_col, gampaha, 1.10).
cutoff(econ_col, kalutara, 1.06).
cutoff(econ_col, kandy, 1.06).
cutoff(econ_col, matale, 1.02).
cutoff(econ_col, nuwara_eliya, 1.02).
cutoff(econ_col, galle, 1.06).
cutoff(econ_col, matara, 1.02).
cutoff(econ_col, hambantota, 0.98).
cutoff(econ_col, jaffna, 0.98).
cutoff(econ_col, kilinochchi, 0.94).
cutoff(econ_col, mannar, 0.94).
cutoff(econ_col, vavuniya, 0.94).
cutoff(econ_col, mullaitivu, 0.94).
cutoff(econ_col, batticaloa, 0.98).
cutoff(econ_col, ampara, 0.98).
cutoff(econ_col, trincomalee, 0.98).
cutoff(econ_col, kurunegala, 1.06).
cutoff(econ_col, puttalam, 1.02).
cutoff(econ_col, anuradhapura, 1.02).
cutoff(econ_col, polonnaruwa, 0.98).
cutoff(econ_col, badulla, 1.02).
cutoff(econ_col, monaragala, 0.98).
cutoff(econ_col, ratnapura, 1.02).
cutoff(econ_col, kegalle, 1.02).
cutoff(llb_col, colombo, 1.60).
cutoff(llb_col, gampaha, 1.60).
cutoff(llb_col, kalutara, 1.56).
cutoff(llb_col, kandy, 1.56).
cutoff(llb_col, matale, 1.52).
cutoff(llb_col, nuwara_eliya, 1.52).
cutoff(llb_col, galle, 1.56).
cutoff(llb_col, matara, 1.52).
cutoff(llb_col, hambantota, 1.48).
cutoff(llb_col, jaffna, 1.48).
cutoff(llb_col, kilinochchi, 1.44).
cutoff(llb_col, mannar, 1.44).
cutoff(llb_col, vavuniya, 1.44).
cutoff(llb_col, mullaitivu, 1.44).
cutoff(llb_col, batticaloa, 1.48).
cutoff(llb_col, ampara, 1.48).
cutoff(llb_col, trincomalee, 1.48).
cutoff(llb_col, kurunegala, 1.56).
cutoff(llb_col, puttalam, 1.52).
cutoff(llb_col, anuradhapura, 1.52).
cutoff(llb_col, polonnaruwa, 1.48).
cutoff(llb_col, badulla, 1.52).
cutoff(llb_col, monaragala, 1.48).
cutoff(llb_col, ratnapura, 1.52).
cutoff(llb_col, kegalle, 1.52).
cutoff(mgmt_col, colombo, 1.50).
cutoff(mgmt_col, gampaha, 1.50).
cutoff(mgmt_col, kalutara, 1.46).
cutoff(mgmt_col, kandy, 1.46).
cutoff(mgmt_col, matale, 1.42).
cutoff(mgmt_col, nuwara_eliya, 1.42).
cutoff(mgmt_col, galle, 1.46).
cutoff(mgmt_col, matara, 1.42).
cutoff(mgmt_col, hambantota, 1.38).
cutoff(mgmt_col, jaffna, 1.38).
cutoff(mgmt_col, kilinochchi, 1.34).
cutoff(mgmt_col, mannar, 1.34).
cutoff(mgmt_col, vavuniya, 1.34).
cutoff(mgmt_col, mullaitivu, 1.34).
cutoff(mgmt_col, batticaloa, 1.38).
cutoff(mgmt_col, ampara, 1.38).
cutoff(mgmt_col, trincomalee, 1.38).
cutoff(mgmt_col, kurunegala, 1.46).
cutoff(mgmt_col, puttalam, 1.42).
cutoff(mgmt_col, anuradhapura, 1.42).
cutoff(mgmt_col, polonnaruwa, 1.38).
cutoff(mgmt_col, badulla, 1.42).
cutoff(mgmt_col, monaragala, 1.38).
cutoff(mgmt_col, ratnapura, 1.42).
cutoff(mgmt_col, kegalle, 1.42).
cutoff(arts_col, colombo, 0.85).
cutoff(arts_col, gampaha, 0.85).
cutoff(arts_col, kalutara, 0.81).
cutoff(arts_col, kandy, 0.81).
cutoff(arts_col, matale, 0.77).
cutoff(arts_col, nuwara_eliya, 0.77).
cutoff(arts_col, galle, 0.81).
cutoff(arts_col, matara, 0.77).
cutoff(arts_col, hambantota, 0.73).
cutoff(arts_col, jaffna, 0.73).
cutoff(arts_col, kilinochchi, 0.69).
cutoff(arts_col, mannar, 0.69).
cutoff(arts_col, vavuniya, 0.69).
cutoff(arts_col, mullaitivu, 0.69).
cutoff(arts_col, batticaloa, 0.73).
cutoff(arts_col, ampara, 0.73).
cutoff(arts_col, trincomalee, 0.73).
cutoff(arts_col, kurunegala, 0.81).
cutoff(arts_col, puttalam, 0.77).
cutoff(arts_col, anuradhapura, 0.77).
cutoff(arts_col, polonnaruwa, 0.73).
cutoff(arts_col, badulla, 0.77).
cutoff(arts_col, monaragala, 0.73).
cutoff(arts_col, ratnapura, 0.77).
cutoff(arts_col, kegalle, 0.77).
cutoff(bds, colombo, 1.80).
cutoff(bds, gampaha, 1.80).
cutoff(bds, kalutara, 1.76).
cutoff(bds, kandy, 1.76).
cutoff(bds, matale, 1.72).
cutoff(bds, nuwara_eliya, 1.72).
cutoff(bds, galle, 1.76).
cutoff(bds, matara, 1.72).
cutoff(bds, hambantota, 1.68).
cutoff(bds, jaffna, 1.68).
cutoff(bds, kilinochchi, 1.64).
cutoff(bds, mannar, 1.64).
cutoff(bds, vavuniya, 1.64).
cutoff(bds, mullaitivu, 1.64).
cutoff(bds, batticaloa, 1.68).
cutoff(bds, ampara, 1.68).
cutoff(bds, trincomalee, 1.68).
cutoff(bds, kurunegala, 1.76).
cutoff(bds, puttalam, 1.72).
cutoff(bds, anuradhapura, 1.72).
cutoff(bds, polonnaruwa, 1.68).
cutoff(bds, badulla, 1.72).
cutoff(bds, monaragala, 1.68).
cutoff(bds, ratnapura, 1.72).
cutoff(bds, kegalle, 1.72).
cutoff(bvsc, colombo, 1.55).
cutoff(bvsc, gampaha, 1.55).
cutoff(bvsc, kalutara, 1.51).
cutoff(bvsc, kandy, 1.51).
cutoff(bvsc, matale, 1.47).
cutoff(bvsc, nuwara_eliya, 1.47).
cutoff(bvsc, galle, 1.51).
cutoff(bvsc, matara, 1.47).
cutoff(bvsc, hambantota, 1.43).
cutoff(bvsc, jaffna, 1.43).
cutoff(bvsc, kilinochchi, 1.39).
cutoff(bvsc, mannar, 1.39).
cutoff(bvsc, vavuniya, 1.39).
cutoff(bvsc, mullaitivu, 1.39).
cutoff(bvsc, batticaloa, 1.43).
cutoff(bvsc, ampara, 1.43).
cutoff(bvsc, trincomalee, 1.43).
cutoff(bvsc, kurunegala, 1.51).
cutoff(bvsc, puttalam, 1.47).
cutoff(bvsc, anuradhapura, 1.47).
cutoff(bvsc, polonnaruwa, 1.43).
cutoff(bvsc, badulla, 1.47).
cutoff(bvsc, monaragala, 1.43).
cutoff(bvsc, ratnapura, 1.47).
cutoff(bvsc, kegalle, 1.47).
cutoff(med_per, colombo, 1.90).
cutoff(med_per, gampaha, 1.90).
cutoff(med_per, kalutara, 1.86).
cutoff(med_per, kandy, 1.86).
cutoff(med_per, matale, 1.82).
cutoff(med_per, nuwara_eliya, 1.82).
cutoff(med_per, galle, 1.86).
cutoff(med_per, matara, 1.82).
cutoff(med_per, hambantota, 1.78).
cutoff(med_per, jaffna, 1.78).
cutoff(med_per, kilinochchi, 1.74).
cutoff(med_per, mannar, 1.74).
cutoff(med_per, vavuniya, 1.74).
cutoff(med_per, mullaitivu, 1.74).
cutoff(med_per, batticaloa, 1.78).
cutoff(med_per, ampara, 1.78).
cutoff(med_per, trincomalee, 1.78).
cutoff(med_per, kurunegala, 1.86).
cutoff(med_per, puttalam, 1.82).
cutoff(med_per, anuradhapura, 1.82).
cutoff(med_per, polonnaruwa, 1.78).
cutoff(med_per, badulla, 1.82).
cutoff(med_per, monaragala, 1.78).
cutoff(med_per, ratnapura, 1.82).
cutoff(med_per, kegalle, 1.82).
cutoff(eng_per, colombo, 1.78).
cutoff(eng_per, gampaha, 1.78).
cutoff(eng_per, kalutara, 1.74).
cutoff(eng_per, kandy, 1.74).
cutoff(eng_per, matale, 1.70).
cutoff(eng_per, nuwara_eliya, 1.70).
cutoff(eng_per, galle, 1.74).
cutoff(eng_per, matara, 1.70).
cutoff(eng_per, hambantota, 1.66).
cutoff(eng_per, jaffna, 1.66).
cutoff(eng_per, kilinochchi, 1.62).
cutoff(eng_per, mannar, 1.62).
cutoff(eng_per, vavuniya, 1.62).
cutoff(eng_per, mullaitivu, 1.62).
cutoff(eng_per, batticaloa, 1.66).
cutoff(eng_per, ampara, 1.66).
cutoff(eng_per, trincomalee, 1.66).
cutoff(eng_per, kurunegala, 1.74).
cutoff(eng_per, puttalam, 1.70).
cutoff(eng_per, anuradhapura, 1.70).
cutoff(eng_per, polonnaruwa, 1.66).
cutoff(eng_per, badulla, 1.70).
cutoff(eng_per, monaragala, 1.66).
cutoff(eng_per, ratnapura, 1.70).
cutoff(eng_per, kegalle, 1.70).
cutoff(agri_per, colombo, 1.25).
cutoff(agri_per, gampaha, 1.25).
cutoff(agri_per, kalutara, 1.21).
cutoff(agri_per, kandy, 1.21).
cutoff(agri_per, matale, 1.17).
cutoff(agri_per, nuwara_eliya, 1.17).
cutoff(agri_per, galle, 1.21).
cutoff(agri_per, matara, 1.17).
cutoff(agri_per, hambantota, 1.13).
cutoff(agri_per, jaffna, 1.13).
cutoff(agri_per, kilinochchi, 1.09).
cutoff(agri_per, mannar, 1.09).
cutoff(agri_per, vavuniya, 1.09).
cutoff(agri_per, mullaitivu, 1.09).
cutoff(agri_per, batticaloa, 1.13).
cutoff(agri_per, ampara, 1.13).
cutoff(agri_per, trincomalee, 1.13).
cutoff(agri_per, kurunegala, 1.21).
cutoff(agri_per, puttalam, 1.17).
cutoff(agri_per, anuradhapura, 1.17).
cutoff(agri_per, polonnaruwa, 1.13).
cutoff(agri_per, badulla, 1.17).
cutoff(agri_per, monaragala, 1.13).
cutoff(agri_per, ratnapura, 1.17).
cutoff(agri_per, kegalle, 1.17).
cutoff(sci_per, colombo, 1.10).
cutoff(sci_per, gampaha, 1.10).
cutoff(sci_per, kalutara, 1.06).
cutoff(sci_per, kandy, 1.06).
cutoff(sci_per, matale, 1.02).
cutoff(sci_per, nuwara_eliya, 1.02).
cutoff(sci_per, galle, 1.06).
cutoff(sci_per, matara, 1.02).
cutoff(sci_per, hambantota, 0.98).
cutoff(sci_per, jaffna, 0.98).
cutoff(sci_per, kilinochchi, 0.94).
cutoff(sci_per, mannar, 0.94).
cutoff(sci_per, vavuniya, 0.94).
cutoff(sci_per, mullaitivu, 0.94).
cutoff(sci_per, batticaloa, 0.98).
cutoff(sci_per, ampara, 0.98).
cutoff(sci_per, trincomalee, 0.98).
cutoff(sci_per, kurunegala, 1.06).
cutoff(sci_per, puttalam, 1.02).
cutoff(sci_per, anuradhapura, 1.02).
cutoff(sci_per, polonnaruwa, 0.98).
cutoff(sci_per, badulla, 1.02).
cutoff(sci_per, monaragala, 0.98).
cutoff(sci_per, ratnapura, 1.02).
cutoff(sci_per, kegalle, 1.02).
cutoff(arts_per, colombo, 0.80).
cutoff(arts_per, gampaha, 0.80).
cutoff(arts_per, kalutara, 0.76).
cutoff(arts_per, kandy, 0.76).
cutoff(arts_per, matale, 0.72).
cutoff(arts_per, nuwara_eliya, 0.72).
cutoff(arts_per, galle, 0.76).
cutoff(arts_per, matara, 0.72).
cutoff(arts_per, hambantota, 0.68).
cutoff(arts_per, jaffna, 0.68).
cutoff(arts_per, kilinochchi, 0.64).
cutoff(arts_per, mannar, 0.64).
cutoff(arts_per, vavuniya, 0.64).
cutoff(arts_per, mullaitivu, 0.64).
cutoff(arts_per, batticaloa, 0.68).
cutoff(arts_per, ampara, 0.68).
cutoff(arts_per, trincomalee, 0.68).
cutoff(arts_per, kurunegala, 0.76).
cutoff(arts_per, puttalam, 0.72).
cutoff(arts_per, anuradhapura, 0.72).
cutoff(arts_per, polonnaruwa, 0.68).
cutoff(arts_per, badulla, 0.72).
cutoff(arts_per, monaragala, 0.68).
cutoff(arts_per, ratnapura, 0.72).
cutoff(arts_per, kegalle, 0.72).
cutoff(dental_per, colombo, 1.40).
cutoff(dental_per, gampaha, 1.40).
cutoff(dental_per, kalutara, 1.36).
cutoff(dental_per, kandy, 1.36).
cutoff(dental_per, matale, 1.32).
cutoff(dental_per, nuwara_eliya, 1.32).
cutoff(dental_per, galle, 1.36).
cutoff(dental_per, matara, 1.32).
cutoff(dental_per, hambantota, 1.28).
cutoff(dental_per, jaffna, 1.28).
cutoff(dental_per, kilinochchi, 1.24).
cutoff(dental_per, mannar, 1.24).
cutoff(dental_per, vavuniya, 1.24).
cutoff(dental_per, mullaitivu, 1.24).
cutoff(dental_per, batticaloa, 1.28).
cutoff(dental_per, ampara, 1.28).
cutoff(dental_per, trincomalee, 1.28).
cutoff(dental_per, kurunegala, 1.36).
cutoff(dental_per, puttalam, 1.32).
cutoff(dental_per, anuradhapura, 1.32).
cutoff(dental_per, polonnaruwa, 1.28).
cutoff(dental_per, badulla, 1.32).
cutoff(dental_per, monaragala, 1.28).
cutoff(dental_per, ratnapura, 1.32).
cutoff(dental_per, kegalle, 1.32).
cutoff(bba, colombo, 1.45).
cutoff(bba, gampaha, 1.45).
cutoff(bba, kalutara, 1.41).
cutoff(bba, kandy, 1.41).
cutoff(bba, matale, 1.37).
cutoff(bba, nuwara_eliya, 1.37).
cutoff(bba, galle, 1.41).
cutoff(bba, matara, 1.37).
cutoff(bba, hambantota, 1.33).
cutoff(bba, jaffna, 1.33).
cutoff(bba, kilinochchi, 1.29).
cutoff(bba, mannar, 1.29).
cutoff(bba, vavuniya, 1.29).
cutoff(bba, mullaitivu, 1.29).
cutoff(bba, batticaloa, 1.33).
cutoff(bba, ampara, 1.33).
cutoff(bba, trincomalee, 1.33).
cutoff(bba, kurunegala, 1.41).
cutoff(bba, puttalam, 1.37).
cutoff(bba, anuradhapura, 1.37).
cutoff(bba, polonnaruwa, 1.33).
cutoff(bba, badulla, 1.37).
cutoff(bba, monaragala, 1.33).
cutoff(bba, ratnapura, 1.37).
cutoff(bba, kegalle, 1.37).
cutoff(acc, colombo, 1.55).
cutoff(acc, gampaha, 1.55).
cutoff(acc, kalutara, 1.51).
cutoff(acc, kandy, 1.51).
cutoff(acc, matale, 1.47).
cutoff(acc, nuwara_eliya, 1.47).
cutoff(acc, galle, 1.51).
cutoff(acc, matara, 1.47).
cutoff(acc, hambantota, 1.43).
cutoff(acc, jaffna, 1.43).
cutoff(acc, kilinochchi, 1.39).
cutoff(acc, mannar, 1.39).
cutoff(acc, vavuniya, 1.39).
cutoff(acc, mullaitivu, 1.39).
cutoff(acc, batticaloa, 1.43).
cutoff(acc, ampara, 1.43).
cutoff(acc, trincomalee, 1.43).
cutoff(acc, kurunegala, 1.51).
cutoff(acc, puttalam, 1.47).
cutoff(acc, anuradhapura, 1.47).
cutoff(acc, polonnaruwa, 1.43).
cutoff(acc, badulla, 1.47).
cutoff(acc, monaragala, 1.43).
cutoff(acc, ratnapura, 1.47).
cutoff(acc, kegalle, 1.47).
cutoff(med_sjp, colombo, 1.88).
cutoff(med_sjp, gampaha, 1.88).
cutoff(med_sjp, kalutara, 1.84).
cutoff(med_sjp, kandy, 1.84).
cutoff(med_sjp, matale, 1.80).
cutoff(med_sjp, nuwara_eliya, 1.80).
cutoff(med_sjp, galle, 1.84).
cutoff(med_sjp, matara, 1.80).
cutoff(med_sjp, hambantota, 1.76).
cutoff(med_sjp, jaffna, 1.76).
cutoff(med_sjp, kilinochchi, 1.72).
cutoff(med_sjp, mannar, 1.72).
cutoff(med_sjp, vavuniya, 1.72).
cutoff(med_sjp, mullaitivu, 1.72).
cutoff(med_sjp, batticaloa, 1.76).
cutoff(med_sjp, ampara, 1.76).
cutoff(med_sjp, trincomalee, 1.76).
cutoff(med_sjp, kurunegala, 1.84).
cutoff(med_sjp, puttalam, 1.80).
cutoff(med_sjp, anuradhapura, 1.80).
cutoff(med_sjp, polonnaruwa, 1.76).
cutoff(med_sjp, badulla, 1.80).
cutoff(med_sjp, monaragala, 1.76).
cutoff(med_sjp, ratnapura, 1.80).
cutoff(med_sjp, kegalle, 1.80).
cutoff(eng_sjp, colombo, 1.65).
cutoff(eng_sjp, gampaha, 1.65).
cutoff(eng_sjp, kalutara, 1.61).
cutoff(eng_sjp, kandy, 1.61).
cutoff(eng_sjp, matale, 1.57).
cutoff(eng_sjp, nuwara_eliya, 1.57).
cutoff(eng_sjp, galle, 1.61).
cutoff(eng_sjp, matara, 1.57).
cutoff(eng_sjp, hambantota, 1.53).
cutoff(eng_sjp, jaffna, 1.53).
cutoff(eng_sjp, kilinochchi, 1.49).
cutoff(eng_sjp, mannar, 1.49).
cutoff(eng_sjp, vavuniya, 1.49).
cutoff(eng_sjp, mullaitivu, 1.49).
cutoff(eng_sjp, batticaloa, 1.53).
cutoff(eng_sjp, ampara, 1.53).
cutoff(eng_sjp, trincomalee, 1.53).
cutoff(eng_sjp, kurunegala, 1.61).
cutoff(eng_sjp, puttalam, 1.57).
cutoff(eng_sjp, anuradhapura, 1.57).
cutoff(eng_sjp, polonnaruwa, 1.53).
cutoff(eng_sjp, badulla, 1.57).
cutoff(eng_sjp, monaragala, 1.53).
cutoff(eng_sjp, ratnapura, 1.57).
cutoff(eng_sjp, kegalle, 1.57).
cutoff(sci_sjp, colombo, 1.05).
cutoff(sci_sjp, gampaha, 1.05).
cutoff(sci_sjp, kalutara, 1.01).
cutoff(sci_sjp, kandy, 1.01).
cutoff(sci_sjp, matale, 0.97).
cutoff(sci_sjp, nuwara_eliya, 0.97).
cutoff(sci_sjp, galle, 1.01).
cutoff(sci_sjp, matara, 0.97).
cutoff(sci_sjp, hambantota, 0.93).
cutoff(sci_sjp, jaffna, 0.93).
cutoff(sci_sjp, kilinochchi, 0.89).
cutoff(sci_sjp, mannar, 0.89).
cutoff(sci_sjp, vavuniya, 0.89).
cutoff(sci_sjp, mullaitivu, 0.89).
cutoff(sci_sjp, batticaloa, 0.93).
cutoff(sci_sjp, ampara, 0.93).
cutoff(sci_sjp, trincomalee, 0.93).
cutoff(sci_sjp, kurunegala, 1.01).
cutoff(sci_sjp, puttalam, 0.97).
cutoff(sci_sjp, anuradhapura, 0.97).
cutoff(sci_sjp, polonnaruwa, 0.93).
cutoff(sci_sjp, badulla, 0.97).
cutoff(sci_sjp, monaragala, 0.93).
cutoff(sci_sjp, ratnapura, 0.97).
cutoff(sci_sjp, kegalle, 0.97).
cutoff(mgmt_sjp, colombo, 1.40).
cutoff(mgmt_sjp, gampaha, 1.40).
cutoff(mgmt_sjp, kalutara, 1.36).
cutoff(mgmt_sjp, kandy, 1.36).
cutoff(mgmt_sjp, matale, 1.32).
cutoff(mgmt_sjp, nuwara_eliya, 1.32).
cutoff(mgmt_sjp, galle, 1.36).
cutoff(mgmt_sjp, matara, 1.32).
cutoff(mgmt_sjp, hambantota, 1.28).
cutoff(mgmt_sjp, jaffna, 1.28).
cutoff(mgmt_sjp, kilinochchi, 1.24).
cutoff(mgmt_sjp, mannar, 1.24).
cutoff(mgmt_sjp, vavuniya, 1.24).
cutoff(mgmt_sjp, mullaitivu, 1.24).
cutoff(mgmt_sjp, batticaloa, 1.28).
cutoff(mgmt_sjp, ampara, 1.28).
cutoff(mgmt_sjp, trincomalee, 1.28).
cutoff(mgmt_sjp, kurunegala, 1.36).
cutoff(mgmt_sjp, puttalam, 1.32).
cutoff(mgmt_sjp, anuradhapura, 1.32).
cutoff(mgmt_sjp, polonnaruwa, 1.28).
cutoff(mgmt_sjp, badulla, 1.32).
cutoff(mgmt_sjp, monaragala, 1.28).
cutoff(mgmt_sjp, ratnapura, 1.32).
cutoff(mgmt_sjp, kegalle, 1.32).
cutoff(ba_kel, colombo, 0.80).
cutoff(ba_kel, gampaha, 0.80).
cutoff(ba_kel, kalutara, 0.76).
cutoff(ba_kel, kandy, 0.76).
cutoff(ba_kel, matale, 0.72).
cutoff(ba_kel, nuwara_eliya, 0.72).
cutoff(ba_kel, galle, 0.76).
cutoff(ba_kel, matara, 0.72).
cutoff(ba_kel, hambantota, 0.68).
cutoff(ba_kel, jaffna, 0.68).
cutoff(ba_kel, kilinochchi, 0.64).
cutoff(ba_kel, mannar, 0.64).
cutoff(ba_kel, vavuniya, 0.64).
cutoff(ba_kel, mullaitivu, 0.64).
cutoff(ba_kel, batticaloa, 0.68).
cutoff(ba_kel, ampara, 0.68).
cutoff(ba_kel, trincomalee, 0.68).
cutoff(ba_kel, kurunegala, 0.76).
cutoff(ba_kel, puttalam, 0.72).
cutoff(ba_kel, anuradhapura, 0.72).
cutoff(ba_kel, polonnaruwa, 0.68).
cutoff(ba_kel, badulla, 0.72).
cutoff(ba_kel, monaragala, 0.68).
cutoff(ba_kel, ratnapura, 0.72).
cutoff(ba_kel, kegalle, 0.72).
cutoff(med_kel, colombo, 1.86).
cutoff(med_kel, gampaha, 1.86).
cutoff(med_kel, kalutara, 1.82).
cutoff(med_kel, kandy, 1.82).
cutoff(med_kel, matale, 1.78).
cutoff(med_kel, nuwara_eliya, 1.78).
cutoff(med_kel, galle, 1.82).
cutoff(med_kel, matara, 1.78).
cutoff(med_kel, hambantota, 1.74).
cutoff(med_kel, jaffna, 1.74).
cutoff(med_kel, kilinochchi, 1.70).
cutoff(med_kel, mannar, 1.70).
cutoff(med_kel, vavuniya, 1.70).
cutoff(med_kel, mullaitivu, 1.70).
cutoff(med_kel, batticaloa, 1.74).
cutoff(med_kel, ampara, 1.74).
cutoff(med_kel, trincomalee, 1.74).
cutoff(med_kel, kurunegala, 1.82).
cutoff(med_kel, puttalam, 1.78).
cutoff(med_kel, anuradhapura, 1.78).
cutoff(med_kel, polonnaruwa, 1.74).
cutoff(med_kel, badulla, 1.78).
cutoff(med_kel, monaragala, 1.74).
cutoff(med_kel, ratnapura, 1.78).
cutoff(med_kel, kegalle, 1.78).
cutoff(sci_kel, colombo, 1.00).
cutoff(sci_kel, gampaha, 1.00).
cutoff(sci_kel, kalutara, 0.96).
cutoff(sci_kel, kandy, 0.96).
cutoff(sci_kel, matale, 0.92).
cutoff(sci_kel, nuwara_eliya, 0.92).
cutoff(sci_kel, galle, 0.96).
cutoff(sci_kel, matara, 0.92).
cutoff(sci_kel, hambantota, 0.88).
cutoff(sci_kel, jaffna, 0.88).
cutoff(sci_kel, kilinochchi, 0.84).
cutoff(sci_kel, mannar, 0.84).
cutoff(sci_kel, vavuniya, 0.84).
cutoff(sci_kel, mullaitivu, 0.84).
cutoff(sci_kel, batticaloa, 0.88).
cutoff(sci_kel, ampara, 0.88).
cutoff(sci_kel, trincomalee, 0.88).
cutoff(sci_kel, kurunegala, 0.96).
cutoff(sci_kel, puttalam, 0.92).
cutoff(sci_kel, anuradhapura, 0.92).
cutoff(sci_kel, polonnaruwa, 0.88).
cutoff(sci_kel, badulla, 0.92).
cutoff(sci_kel, monaragala, 0.88).
cutoff(sci_kel, ratnapura, 0.92).
cutoff(sci_kel, kegalle, 0.92).
cutoff(comp_kel, colombo, 1.55).
cutoff(comp_kel, gampaha, 1.55).
cutoff(comp_kel, kalutara, 1.51).
cutoff(comp_kel, kandy, 1.51).
cutoff(comp_kel, matale, 1.47).
cutoff(comp_kel, nuwara_eliya, 1.47).
cutoff(comp_kel, galle, 1.51).
cutoff(comp_kel, matara, 1.47).
cutoff(comp_kel, hambantota, 1.43).
cutoff(comp_kel, jaffna, 1.43).
cutoff(comp_kel, kilinochchi, 1.39).
cutoff(comp_kel, mannar, 1.39).
cutoff(comp_kel, vavuniya, 1.39).
cutoff(comp_kel, mullaitivu, 1.39).
cutoff(comp_kel, batticaloa, 1.43).
cutoff(comp_kel, ampara, 1.43).
cutoff(comp_kel, trincomalee, 1.43).
cutoff(comp_kel, kurunegala, 1.51).
cutoff(comp_kel, puttalam, 1.47).
cutoff(comp_kel, anuradhapura, 1.47).
cutoff(comp_kel, polonnaruwa, 1.43).
cutoff(comp_kel, badulla, 1.47).
cutoff(comp_kel, monaragala, 1.43).
cutoff(comp_kel, ratnapura, 1.47).
cutoff(comp_kel, kegalle, 1.47).
cutoff(comm_kel, colombo, 1.30).
cutoff(comm_kel, gampaha, 1.30).
cutoff(comm_kel, kalutara, 1.26).
cutoff(comm_kel, kandy, 1.26).
cutoff(comm_kel, matale, 1.22).
cutoff(comm_kel, nuwara_eliya, 1.22).
cutoff(comm_kel, galle, 1.26).
cutoff(comm_kel, matara, 1.22).
cutoff(comm_kel, hambantota, 1.18).
cutoff(comm_kel, jaffna, 1.18).
cutoff(comm_kel, kilinochchi, 1.14).
cutoff(comm_kel, mannar, 1.14).
cutoff(comm_kel, vavuniya, 1.14).
cutoff(comm_kel, mullaitivu, 1.14).
cutoff(comm_kel, batticaloa, 1.18).
cutoff(comm_kel, ampara, 1.18).
cutoff(comm_kel, trincomalee, 1.18).
cutoff(comm_kel, kurunegala, 1.26).
cutoff(comm_kel, puttalam, 1.22).
cutoff(comm_kel, anuradhapura, 1.22).
cutoff(comm_kel, polonnaruwa, 1.18).
cutoff(comm_kel, badulla, 1.22).
cutoff(comm_kel, monaragala, 1.18).
cutoff(comm_kel, ratnapura, 1.22).
cutoff(comm_kel, kegalle, 1.22).
cutoff(eng, colombo, 1.85).
cutoff(eng, gampaha, 1.85).
cutoff(eng, kalutara, 1.81).
cutoff(eng, kandy, 1.81).
cutoff(eng, matale, 1.77).
cutoff(eng, nuwara_eliya, 1.77).
cutoff(eng, galle, 1.81).
cutoff(eng, matara, 1.77).
cutoff(eng, hambantota, 1.73).
cutoff(eng, jaffna, 1.73).
cutoff(eng, kilinochchi, 1.69).
cutoff(eng, mannar, 1.69).
cutoff(eng, vavuniya, 1.69).
cutoff(eng, mullaitivu, 1.69).
cutoff(eng, batticaloa, 1.73).
cutoff(eng, ampara, 1.73).
cutoff(eng, trincomalee, 1.73).
cutoff(eng, kurunegala, 1.81).
cutoff(eng, puttalam, 1.77).
cutoff(eng, anuradhapura, 1.77).
cutoff(eng, polonnaruwa, 1.73).
cutoff(eng, badulla, 1.77).
cutoff(eng, monaragala, 1.73).
cutoff(eng, ratnapura, 1.77).
cutoff(eng, kegalle, 1.77).
cutoff(aie, colombo, 2.00).
cutoff(aie, gampaha, 2.00).
cutoff(aie, kalutara, 1.96).
cutoff(aie, kandy, 1.96).
cutoff(aie, matale, 1.92).
cutoff(aie, nuwara_eliya, 1.92).
cutoff(aie, galle, 1.96).
cutoff(aie, matara, 1.92).
cutoff(aie, hambantota, 1.88).
cutoff(aie, jaffna, 1.88).
cutoff(aie, kilinochchi, 1.84).
cutoff(aie, mannar, 1.84).
cutoff(aie, vavuniya, 1.84).
cutoff(aie, mullaitivu, 1.84).
cutoff(aie, batticaloa, 1.88).
cutoff(aie, ampara, 1.88).
cutoff(aie, trincomalee, 1.88).
cutoff(aie, kurunegala, 1.96).
cutoff(aie, puttalam, 1.92).
cutoff(aie, anuradhapura, 1.92).
cutoff(aie, polonnaruwa, 1.88).
cutoff(aie, badulla, 1.92).
cutoff(aie, monaragala, 1.88).
cutoff(aie, ratnapura, 1.92).
cutoff(aie, kegalle, 1.92).
cutoff(arch, colombo, 1.50).
cutoff(arch, gampaha, 1.50).
cutoff(arch, kalutara, 1.46).
cutoff(arch, kandy, 1.46).
cutoff(arch, matale, 1.42).
cutoff(arch, nuwara_eliya, 1.42).
cutoff(arch, galle, 1.46).
cutoff(arch, matara, 1.42).
cutoff(arch, hambantota, 1.38).
cutoff(arch, jaffna, 1.38).
cutoff(arch, kilinochchi, 1.34).
cutoff(arch, mannar, 1.34).
cutoff(arch, vavuniya, 1.34).
cutoff(arch, mullaitivu, 1.34).
cutoff(arch, batticaloa, 1.38).
cutoff(arch, ampara, 1.38).
cutoff(arch, trincomalee, 1.38).
cutoff(arch, kurunegala, 1.46).
cutoff(arch, puttalam, 1.42).
cutoff(arch, anuradhapura, 1.42).
cutoff(arch, polonnaruwa, 1.38).
cutoff(arch, badulla, 1.42).
cutoff(arch, monaragala, 1.38).
cutoff(arch, ratnapura, 1.42).
cutoff(arch, kegalle, 1.42).
cutoff(it_mor, colombo, 1.50).
cutoff(it_mor, gampaha, 1.50).
cutoff(it_mor, kalutara, 1.46).
cutoff(it_mor, kandy, 1.46).
cutoff(it_mor, matale, 1.42).
cutoff(it_mor, nuwara_eliya, 1.42).
cutoff(it_mor, galle, 1.46).
cutoff(it_mor, matara, 1.42).
cutoff(it_mor, hambantota, 1.38).
cutoff(it_mor, jaffna, 1.38).
cutoff(it_mor, kilinochchi, 1.34).
cutoff(it_mor, mannar, 1.34).
cutoff(it_mor, vavuniya, 1.34).
cutoff(it_mor, mullaitivu, 1.34).
cutoff(it_mor, batticaloa, 1.38).
cutoff(it_mor, ampara, 1.38).
cutoff(it_mor, trincomalee, 1.38).
cutoff(it_mor, kurunegala, 1.46).
cutoff(it_mor, puttalam, 1.42).
cutoff(it_mor, anuradhapura, 1.42).
cutoff(it_mor, polonnaruwa, 1.38).
cutoff(it_mor, badulla, 1.42).
cutoff(it_mor, monaragala, 1.38).
cutoff(it_mor, ratnapura, 1.42).
cutoff(it_mor, kegalle, 1.42).
cutoff(itm_mor, colombo, 1.55).
cutoff(itm_mor, gampaha, 1.55).
cutoff(itm_mor, kalutara, 1.51).
cutoff(itm_mor, kandy, 1.51).
cutoff(itm_mor, matale, 1.47).
cutoff(itm_mor, nuwara_eliya, 1.47).
cutoff(itm_mor, galle, 1.51).
cutoff(itm_mor, matara, 1.47).
cutoff(itm_mor, hambantota, 1.43).
cutoff(itm_mor, jaffna, 1.43).
cutoff(itm_mor, kilinochchi, 1.39).
cutoff(itm_mor, mannar, 1.39).
cutoff(itm_mor, vavuniya, 1.39).
cutoff(itm_mor, mullaitivu, 1.39).
cutoff(itm_mor, batticaloa, 1.43).
cutoff(itm_mor, ampara, 1.43).
cutoff(itm_mor, trincomalee, 1.43).
cutoff(itm_mor, kurunegala, 1.51).
cutoff(itm_mor, puttalam, 1.47).
cutoff(itm_mor, anuradhapura, 1.47).
cutoff(itm_mor, polonnaruwa, 1.43).
cutoff(itm_mor, badulla, 1.47).
cutoff(itm_mor, monaragala, 1.43).
cutoff(itm_mor, ratnapura, 1.47).
cutoff(itm_mor, kegalle, 1.47).
cutoff(design_mor, colombo, 1.20).
cutoff(design_mor, gampaha, 1.20).
cutoff(design_mor, kalutara, 1.16).
cutoff(design_mor, kandy, 1.16).
cutoff(design_mor, matale, 1.12).
cutoff(design_mor, nuwara_eliya, 1.12).
cutoff(design_mor, galle, 1.16).
cutoff(design_mor, matara, 1.12).
cutoff(design_mor, hambantota, 1.08).
cutoff(design_mor, jaffna, 1.08).
cutoff(design_mor, kilinochchi, 1.04).
cutoff(design_mor, mannar, 1.04).
cutoff(design_mor, vavuniya, 1.04).
cutoff(design_mor, mullaitivu, 1.04).
cutoff(design_mor, batticaloa, 1.08).
cutoff(design_mor, ampara, 1.08).
cutoff(design_mor, trincomalee, 1.08).
cutoff(design_mor, kurunegala, 1.16).
cutoff(design_mor, puttalam, 1.12).
cutoff(design_mor, anuradhapura, 1.12).
cutoff(design_mor, polonnaruwa, 1.08).
cutoff(design_mor, badulla, 1.12).
cutoff(design_mor, monaragala, 1.08).
cutoff(design_mor, ratnapura, 1.12).
cutoff(design_mor, kegalle, 1.12).
cutoff(med_ruh, colombo, 1.80).
cutoff(med_ruh, gampaha, 1.80).
cutoff(med_ruh, kalutara, 1.76).
cutoff(med_ruh, kandy, 1.76).
cutoff(med_ruh, matale, 1.72).
cutoff(med_ruh, nuwara_eliya, 1.72).
cutoff(med_ruh, galle, 1.76).
cutoff(med_ruh, matara, 1.72).
cutoff(med_ruh, hambantota, 1.68).
cutoff(med_ruh, jaffna, 1.68).
cutoff(med_ruh, kilinochchi, 1.64).
cutoff(med_ruh, mannar, 1.64).
cutoff(med_ruh, vavuniya, 1.64).
cutoff(med_ruh, mullaitivu, 1.64).
cutoff(med_ruh, batticaloa, 1.68).
cutoff(med_ruh, ampara, 1.68).
cutoff(med_ruh, trincomalee, 1.68).
cutoff(med_ruh, kurunegala, 1.76).
cutoff(med_ruh, puttalam, 1.72).
cutoff(med_ruh, anuradhapura, 1.72).
cutoff(med_ruh, polonnaruwa, 1.68).
cutoff(med_ruh, badulla, 1.72).
cutoff(med_ruh, monaragala, 1.68).
cutoff(med_ruh, ratnapura, 1.72).
cutoff(med_ruh, kegalle, 1.72).
cutoff(eng_ruh, colombo, 1.55).
cutoff(eng_ruh, gampaha, 1.55).
cutoff(eng_ruh, kalutara, 1.51).
cutoff(eng_ruh, kandy, 1.51).
cutoff(eng_ruh, matale, 1.47).
cutoff(eng_ruh, nuwara_eliya, 1.47).
cutoff(eng_ruh, galle, 1.51).
cutoff(eng_ruh, matara, 1.47).
cutoff(eng_ruh, hambantota, 1.43).
cutoff(eng_ruh, jaffna, 1.43).
cutoff(eng_ruh, kilinochchi, 1.39).
cutoff(eng_ruh, mannar, 1.39).
cutoff(eng_ruh, vavuniya, 1.39).
cutoff(eng_ruh, mullaitivu, 1.39).
cutoff(eng_ruh, batticaloa, 1.43).
cutoff(eng_ruh, ampara, 1.43).
cutoff(eng_ruh, trincomalee, 1.43).
cutoff(eng_ruh, kurunegala, 1.51).
cutoff(eng_ruh, puttalam, 1.47).
cutoff(eng_ruh, anuradhapura, 1.47).
cutoff(eng_ruh, polonnaruwa, 1.43).
cutoff(eng_ruh, badulla, 1.47).
cutoff(eng_ruh, monaragala, 1.43).
cutoff(eng_ruh, ratnapura, 1.47).
cutoff(eng_ruh, kegalle, 1.47).
cutoff(sci_ruh, colombo, 0.95).
cutoff(sci_ruh, gampaha, 0.95).
cutoff(sci_ruh, kalutara, 0.91).
cutoff(sci_ruh, kandy, 0.91).
cutoff(sci_ruh, matale, 0.87).
cutoff(sci_ruh, nuwara_eliya, 0.87).
cutoff(sci_ruh, galle, 0.91).
cutoff(sci_ruh, matara, 0.87).
cutoff(sci_ruh, hambantota, 0.83).
cutoff(sci_ruh, jaffna, 0.83).
cutoff(sci_ruh, kilinochchi, 0.79).
cutoff(sci_ruh, mannar, 0.79).
cutoff(sci_ruh, vavuniya, 0.79).
cutoff(sci_ruh, mullaitivu, 0.79).
cutoff(sci_ruh, batticaloa, 0.83).
cutoff(sci_ruh, ampara, 0.83).
cutoff(sci_ruh, trincomalee, 0.83).
cutoff(sci_ruh, kurunegala, 0.91).
cutoff(sci_ruh, puttalam, 0.87).
cutoff(sci_ruh, anuradhapura, 0.87).
cutoff(sci_ruh, polonnaruwa, 0.83).
cutoff(sci_ruh, badulla, 0.87).
cutoff(sci_ruh, monaragala, 0.83).
cutoff(sci_ruh, ratnapura, 0.87).
cutoff(sci_ruh, kegalle, 0.87).
cutoff(agri_ruh, colombo, 1.10).
cutoff(agri_ruh, gampaha, 1.10).
cutoff(agri_ruh, kalutara, 1.06).
cutoff(agri_ruh, kandy, 1.06).
cutoff(agri_ruh, matale, 1.02).
cutoff(agri_ruh, nuwara_eliya, 1.02).
cutoff(agri_ruh, galle, 1.06).
cutoff(agri_ruh, matara, 1.02).
cutoff(agri_ruh, hambantota, 0.98).
cutoff(agri_ruh, jaffna, 0.98).
cutoff(agri_ruh, kilinochchi, 0.94).
cutoff(agri_ruh, mannar, 0.94).
cutoff(agri_ruh, vavuniya, 0.94).
cutoff(agri_ruh, mullaitivu, 0.94).
cutoff(agri_ruh, batticaloa, 0.98).
cutoff(agri_ruh, ampara, 0.98).
cutoff(agri_ruh, trincomalee, 0.98).
cutoff(agri_ruh, kurunegala, 1.06).
cutoff(agri_ruh, puttalam, 1.02).
cutoff(agri_ruh, anuradhapura, 1.02).
cutoff(agri_ruh, polonnaruwa, 0.98).
cutoff(agri_ruh, badulla, 1.02).
cutoff(agri_ruh, monaragala, 0.98).
cutoff(agri_ruh, ratnapura, 1.02).
cutoff(agri_ruh, kegalle, 1.02).
cutoff(mgmt_ruh, colombo, 1.20).
cutoff(mgmt_ruh, gampaha, 1.20).
cutoff(mgmt_ruh, kalutara, 1.16).
cutoff(mgmt_ruh, kandy, 1.16).
cutoff(mgmt_ruh, matale, 1.12).
cutoff(mgmt_ruh, nuwara_eliya, 1.12).
cutoff(mgmt_ruh, galle, 1.16).
cutoff(mgmt_ruh, matara, 1.12).
cutoff(mgmt_ruh, hambantota, 1.08).
cutoff(mgmt_ruh, jaffna, 1.08).
cutoff(mgmt_ruh, kilinochchi, 1.04).
cutoff(mgmt_ruh, mannar, 1.04).
cutoff(mgmt_ruh, vavuniya, 1.04).
cutoff(mgmt_ruh, mullaitivu, 1.04).
cutoff(mgmt_ruh, batticaloa, 1.08).
cutoff(mgmt_ruh, ampara, 1.08).
cutoff(mgmt_ruh, trincomalee, 1.08).
cutoff(mgmt_ruh, kurunegala, 1.16).
cutoff(mgmt_ruh, puttalam, 1.12).
cutoff(mgmt_ruh, anuradhapura, 1.12).
cutoff(mgmt_ruh, polonnaruwa, 1.08).
cutoff(mgmt_ruh, badulla, 1.12).
cutoff(mgmt_ruh, monaragala, 1.08).
cutoff(mgmt_ruh, ratnapura, 1.12).
cutoff(mgmt_ruh, kegalle, 1.12).
cutoff(arts_ruh, colombo, 0.65).
cutoff(arts_ruh, gampaha, 0.65).
cutoff(arts_ruh, kalutara, 0.61).
cutoff(arts_ruh, kandy, 0.61).
cutoff(arts_ruh, matale, 0.57).
cutoff(arts_ruh, nuwara_eliya, 0.57).
cutoff(arts_ruh, galle, 0.61).
cutoff(arts_ruh, matara, 0.57).
cutoff(arts_ruh, hambantota, 0.53).
cutoff(arts_ruh, jaffna, 0.53).
cutoff(arts_ruh, kilinochchi, 0.49).
cutoff(arts_ruh, mannar, 0.49).
cutoff(arts_ruh, vavuniya, 0.49).
cutoff(arts_ruh, mullaitivu, 0.49).
cutoff(arts_ruh, batticaloa, 0.53).
cutoff(arts_ruh, ampara, 0.53).
cutoff(arts_ruh, trincomalee, 0.53).
cutoff(arts_ruh, kurunegala, 0.61).
cutoff(arts_ruh, puttalam, 0.57).
cutoff(arts_ruh, anuradhapura, 0.57).
cutoff(arts_ruh, polonnaruwa, 0.53).
cutoff(arts_ruh, badulla, 0.57).
cutoff(arts_ruh, monaragala, 0.53).
cutoff(arts_ruh, ratnapura, 0.57).
cutoff(arts_ruh, kegalle, 0.57).
cutoff(med_jaf, colombo, 1.65).
cutoff(med_jaf, gampaha, 1.65).
cutoff(med_jaf, kalutara, 1.61).
cutoff(med_jaf, kandy, 1.61).
cutoff(med_jaf, matale, 1.57).
cutoff(med_jaf, nuwara_eliya, 1.57).
cutoff(med_jaf, galle, 1.61).
cutoff(med_jaf, matara, 1.57).
cutoff(med_jaf, hambantota, 1.53).
cutoff(med_jaf, jaffna, 1.53).
cutoff(med_jaf, kilinochchi, 1.49).
cutoff(med_jaf, mannar, 1.49).
cutoff(med_jaf, vavuniya, 1.49).
cutoff(med_jaf, mullaitivu, 1.49).
cutoff(med_jaf, batticaloa, 1.53).
cutoff(med_jaf, ampara, 1.53).
cutoff(med_jaf, trincomalee, 1.53).
cutoff(med_jaf, kurunegala, 1.61).
cutoff(med_jaf, puttalam, 1.57).
cutoff(med_jaf, anuradhapura, 1.57).
cutoff(med_jaf, polonnaruwa, 1.53).
cutoff(med_jaf, badulla, 1.57).
cutoff(med_jaf, monaragala, 1.53).
cutoff(med_jaf, ratnapura, 1.57).
cutoff(med_jaf, kegalle, 1.57).
cutoff(sci_jaf, colombo, 0.85).
cutoff(sci_jaf, gampaha, 0.85).
cutoff(sci_jaf, kalutara, 0.81).
cutoff(sci_jaf, kandy, 0.81).
cutoff(sci_jaf, matale, 0.77).
cutoff(sci_jaf, nuwara_eliya, 0.77).
cutoff(sci_jaf, galle, 0.81).
cutoff(sci_jaf, matara, 0.77).
cutoff(sci_jaf, hambantota, 0.73).
cutoff(sci_jaf, jaffna, 0.73).
cutoff(sci_jaf, kilinochchi, 0.69).
cutoff(sci_jaf, mannar, 0.69).
cutoff(sci_jaf, vavuniya, 0.69).
cutoff(sci_jaf, mullaitivu, 0.69).
cutoff(sci_jaf, batticaloa, 0.73).
cutoff(sci_jaf, ampara, 0.73).
cutoff(sci_jaf, trincomalee, 0.73).
cutoff(sci_jaf, kurunegala, 0.81).
cutoff(sci_jaf, puttalam, 0.77).
cutoff(sci_jaf, anuradhapura, 0.77).
cutoff(sci_jaf, polonnaruwa, 0.73).
cutoff(sci_jaf, badulla, 0.77).
cutoff(sci_jaf, monaragala, 0.73).
cutoff(sci_jaf, ratnapura, 0.77).
cutoff(sci_jaf, kegalle, 0.77).
cutoff(arts_jaf, colombo, 0.55).
cutoff(arts_jaf, gampaha, 0.55).
cutoff(arts_jaf, kalutara, 0.51).
cutoff(arts_jaf, kandy, 0.51).
cutoff(arts_jaf, matale, 0.47).
cutoff(arts_jaf, nuwara_eliya, 0.47).
cutoff(arts_jaf, galle, 0.51).
cutoff(arts_jaf, matara, 0.47).
cutoff(arts_jaf, hambantota, 0.43).
cutoff(arts_jaf, jaffna, 0.43).
cutoff(arts_jaf, kilinochchi, 0.39).
cutoff(arts_jaf, mannar, 0.39).
cutoff(arts_jaf, vavuniya, 0.39).
cutoff(arts_jaf, mullaitivu, 0.39).
cutoff(arts_jaf, batticaloa, 0.43).
cutoff(arts_jaf, ampara, 0.43).
cutoff(arts_jaf, trincomalee, 0.43).
cutoff(arts_jaf, kurunegala, 0.51).
cutoff(arts_jaf, puttalam, 0.47).
cutoff(arts_jaf, anuradhapura, 0.47).
cutoff(arts_jaf, polonnaruwa, 0.43).
cutoff(arts_jaf, badulla, 0.47).
cutoff(arts_jaf, monaragala, 0.43).
cutoff(arts_jaf, ratnapura, 0.47).
cutoff(arts_jaf, kegalle, 0.47).
cutoff(mgmt_jaf, colombo, 1.05).
cutoff(mgmt_jaf, gampaha, 1.05).
cutoff(mgmt_jaf, kalutara, 1.01).
cutoff(mgmt_jaf, kandy, 1.01).
cutoff(mgmt_jaf, matale, 0.97).
cutoff(mgmt_jaf, nuwara_eliya, 0.97).
cutoff(mgmt_jaf, galle, 1.01).
cutoff(mgmt_jaf, matara, 0.97).
cutoff(mgmt_jaf, hambantota, 0.93).
cutoff(mgmt_jaf, jaffna, 0.93).
cutoff(mgmt_jaf, kilinochchi, 0.89).
cutoff(mgmt_jaf, mannar, 0.89).
cutoff(mgmt_jaf, vavuniya, 0.89).
cutoff(mgmt_jaf, mullaitivu, 0.89).
cutoff(mgmt_jaf, batticaloa, 0.93).
cutoff(mgmt_jaf, ampara, 0.93).
cutoff(mgmt_jaf, trincomalee, 0.93).
cutoff(mgmt_jaf, kurunegala, 1.01).
cutoff(mgmt_jaf, puttalam, 0.97).
cutoff(mgmt_jaf, anuradhapura, 0.97).
cutoff(mgmt_jaf, polonnaruwa, 0.93).
cutoff(mgmt_jaf, badulla, 0.97).
cutoff(mgmt_jaf, monaragala, 0.93).
cutoff(mgmt_jaf, ratnapura, 0.97).
cutoff(mgmt_jaf, kegalle, 0.97).
cutoff(agri_jaf, colombo, 1.00).
cutoff(agri_jaf, gampaha, 1.00).
cutoff(agri_jaf, kalutara, 0.96).
cutoff(agri_jaf, kandy, 0.96).
cutoff(agri_jaf, matale, 0.92).
cutoff(agri_jaf, nuwara_eliya, 0.92).
cutoff(agri_jaf, galle, 0.96).
cutoff(agri_jaf, matara, 0.92).
cutoff(agri_jaf, hambantota, 0.88).
cutoff(agri_jaf, jaffna, 0.88).
cutoff(agri_jaf, kilinochchi, 0.84).
cutoff(agri_jaf, mannar, 0.84).
cutoff(agri_jaf, vavuniya, 0.84).
cutoff(agri_jaf, mullaitivu, 0.84).
cutoff(agri_jaf, batticaloa, 0.88).
cutoff(agri_jaf, ampara, 0.88).
cutoff(agri_jaf, trincomalee, 0.88).
cutoff(agri_jaf, kurunegala, 0.96).
cutoff(agri_jaf, puttalam, 0.92).
cutoff(agri_jaf, anuradhapura, 0.92).
cutoff(agri_jaf, polonnaruwa, 0.88).
cutoff(agri_jaf, badulla, 0.92).
cutoff(agri_jaf, monaragala, 0.88).
cutoff(agri_jaf, ratnapura, 0.92).
cutoff(agri_jaf, kegalle, 0.92).
cutoff(med_raj, colombo, 1.78).
cutoff(med_raj, gampaha, 1.78).
cutoff(med_raj, kalutara, 1.74).
cutoff(med_raj, kandy, 1.74).
cutoff(med_raj, matale, 1.70).
cutoff(med_raj, nuwara_eliya, 1.70).
cutoff(med_raj, galle, 1.74).
cutoff(med_raj, matara, 1.70).
cutoff(med_raj, hambantota, 1.66).
cutoff(med_raj, jaffna, 1.66).
cutoff(med_raj, kilinochchi, 1.62).
cutoff(med_raj, mannar, 1.62).
cutoff(med_raj, vavuniya, 1.62).
cutoff(med_raj, mullaitivu, 1.62).
cutoff(med_raj, batticaloa, 1.66).
cutoff(med_raj, ampara, 1.66).
cutoff(med_raj, trincomalee, 1.66).
cutoff(med_raj, kurunegala, 1.74).
cutoff(med_raj, puttalam, 1.70).
cutoff(med_raj, anuradhapura, 1.70).
cutoff(med_raj, polonnaruwa, 1.66).
cutoff(med_raj, badulla, 1.70).
cutoff(med_raj, monaragala, 1.66).
cutoff(med_raj, ratnapura, 1.70).
cutoff(med_raj, kegalle, 1.70).
cutoff(mgmt_raj, colombo, 1.10).
cutoff(mgmt_raj, gampaha, 1.10).
cutoff(mgmt_raj, kalutara, 1.06).
cutoff(mgmt_raj, kandy, 1.06).
cutoff(mgmt_raj, matale, 1.02).
cutoff(mgmt_raj, nuwara_eliya, 1.02).
cutoff(mgmt_raj, galle, 1.06).
cutoff(mgmt_raj, matara, 1.02).
cutoff(mgmt_raj, hambantota, 0.98).
cutoff(mgmt_raj, jaffna, 0.98).
cutoff(mgmt_raj, kilinochchi, 0.94).
cutoff(mgmt_raj, mannar, 0.94).
cutoff(mgmt_raj, vavuniya, 0.94).
cutoff(mgmt_raj, mullaitivu, 0.94).
cutoff(mgmt_raj, batticaloa, 0.98).
cutoff(mgmt_raj, ampara, 0.98).
cutoff(mgmt_raj, trincomalee, 0.98).
cutoff(mgmt_raj, kurunegala, 1.06).
cutoff(mgmt_raj, puttalam, 1.02).
cutoff(mgmt_raj, anuradhapura, 1.02).
cutoff(mgmt_raj, polonnaruwa, 0.98).
cutoff(mgmt_raj, badulla, 1.02).
cutoff(mgmt_raj, monaragala, 0.98).
cutoff(mgmt_raj, ratnapura, 1.02).
cutoff(mgmt_raj, kegalle, 1.02).
cutoff(sci_raj, colombo, 0.90).
cutoff(sci_raj, gampaha, 0.90).
cutoff(sci_raj, kalutara, 0.86).
cutoff(sci_raj, kandy, 0.86).
cutoff(sci_raj, matale, 0.82).
cutoff(sci_raj, nuwara_eliya, 0.82).
cutoff(sci_raj, galle, 0.86).
cutoff(sci_raj, matara, 0.82).
cutoff(sci_raj, hambantota, 0.78).
cutoff(sci_raj, jaffna, 0.78).
cutoff(sci_raj, kilinochchi, 0.74).
cutoff(sci_raj, mannar, 0.74).
cutoff(sci_raj, vavuniya, 0.74).
cutoff(sci_raj, mullaitivu, 0.74).
cutoff(sci_raj, batticaloa, 0.78).
cutoff(sci_raj, ampara, 0.78).
cutoff(sci_raj, trincomalee, 0.78).
cutoff(sci_raj, kurunegala, 0.86).
cutoff(sci_raj, puttalam, 0.82).
cutoff(sci_raj, anuradhapura, 0.82).
cutoff(sci_raj, polonnaruwa, 0.78).
cutoff(sci_raj, badulla, 0.82).
cutoff(sci_raj, monaragala, 0.78).
cutoff(sci_raj, ratnapura, 0.82).
cutoff(sci_raj, kegalle, 0.82).
cutoff(ss_raj, colombo, 0.60).
cutoff(ss_raj, gampaha, 0.60).
cutoff(ss_raj, kalutara, 0.56).
cutoff(ss_raj, kandy, 0.56).
cutoff(ss_raj, matale, 0.52).
cutoff(ss_raj, nuwara_eliya, 0.52).
cutoff(ss_raj, galle, 0.56).
cutoff(ss_raj, matara, 0.52).
cutoff(ss_raj, hambantota, 0.48).
cutoff(ss_raj, jaffna, 0.48).
cutoff(ss_raj, kilinochchi, 0.44).
cutoff(ss_raj, mannar, 0.44).
cutoff(ss_raj, vavuniya, 0.44).
cutoff(ss_raj, mullaitivu, 0.44).
cutoff(ss_raj, batticaloa, 0.48).
cutoff(ss_raj, ampara, 0.48).
cutoff(ss_raj, trincomalee, 0.48).
cutoff(ss_raj, kurunegala, 0.56).
cutoff(ss_raj, puttalam, 0.52).
cutoff(ss_raj, anuradhapura, 0.52).
cutoff(ss_raj, polonnaruwa, 0.48).
cutoff(ss_raj, badulla, 0.52).
cutoff(ss_raj, monaragala, 0.48).
cutoff(ss_raj, ratnapura, 0.52).
cutoff(ss_raj, kegalle, 0.52).
cutoff(agri_raj, colombo, 0.95).
cutoff(agri_raj, gampaha, 0.95).
cutoff(agri_raj, kalutara, 0.91).
cutoff(agri_raj, kandy, 0.91).
cutoff(agri_raj, matale, 0.87).
cutoff(agri_raj, nuwara_eliya, 0.87).
cutoff(agri_raj, galle, 0.91).
cutoff(agri_raj, matara, 0.87).
cutoff(agri_raj, hambantota, 0.83).
cutoff(agri_raj, jaffna, 0.83).
cutoff(agri_raj, kilinochchi, 0.79).
cutoff(agri_raj, mannar, 0.79).
cutoff(agri_raj, vavuniya, 0.79).
cutoff(agri_raj, mullaitivu, 0.79).
cutoff(agri_raj, batticaloa, 0.83).
cutoff(agri_raj, ampara, 0.83).
cutoff(agri_raj, trincomalee, 0.83).
cutoff(agri_raj, kurunegala, 0.91).
cutoff(agri_raj, puttalam, 0.87).
cutoff(agri_raj, anuradhapura, 0.87).
cutoff(agri_raj, polonnaruwa, 0.83).
cutoff(agri_raj, badulla, 0.87).
cutoff(agri_raj, monaragala, 0.83).
cutoff(agri_raj, ratnapura, 0.87).
cutoff(agri_raj, kegalle, 0.87).
cutoff(mgmt_sab, colombo, 1.15).
cutoff(mgmt_sab, gampaha, 1.15).
cutoff(mgmt_sab, kalutara, 1.11).
cutoff(mgmt_sab, kandy, 1.11).
cutoff(mgmt_sab, matale, 1.07).
cutoff(mgmt_sab, nuwara_eliya, 1.07).
cutoff(mgmt_sab, galle, 1.11).
cutoff(mgmt_sab, matara, 1.07).
cutoff(mgmt_sab, hambantota, 1.03).
cutoff(mgmt_sab, jaffna, 1.03).
cutoff(mgmt_sab, kilinochchi, 0.99).
cutoff(mgmt_sab, mannar, 0.99).
cutoff(mgmt_sab, vavuniya, 0.99).
cutoff(mgmt_sab, mullaitivu, 0.99).
cutoff(mgmt_sab, batticaloa, 1.03).
cutoff(mgmt_sab, ampara, 1.03).
cutoff(mgmt_sab, trincomalee, 1.03).
cutoff(mgmt_sab, kurunegala, 1.11).
cutoff(mgmt_sab, puttalam, 1.07).
cutoff(mgmt_sab, anuradhapura, 1.07).
cutoff(mgmt_sab, polonnaruwa, 1.03).
cutoff(mgmt_sab, badulla, 1.07).
cutoff(mgmt_sab, monaragala, 1.03).
cutoff(mgmt_sab, ratnapura, 1.07).
cutoff(mgmt_sab, kegalle, 1.07).
cutoff(sci_sab, colombo, 0.95).
cutoff(sci_sab, gampaha, 0.95).
cutoff(sci_sab, kalutara, 0.91).
cutoff(sci_sab, kandy, 0.91).
cutoff(sci_sab, matale, 0.87).
cutoff(sci_sab, nuwara_eliya, 0.87).
cutoff(sci_sab, galle, 0.91).
cutoff(sci_sab, matara, 0.87).
cutoff(sci_sab, hambantota, 0.83).
cutoff(sci_sab, jaffna, 0.83).
cutoff(sci_sab, kilinochchi, 0.79).
cutoff(sci_sab, mannar, 0.79).
cutoff(sci_sab, vavuniya, 0.79).
cutoff(sci_sab, mullaitivu, 0.79).
cutoff(sci_sab, batticaloa, 0.83).
cutoff(sci_sab, ampara, 0.83).
cutoff(sci_sab, trincomalee, 0.83).
cutoff(sci_sab, kurunegala, 0.91).
cutoff(sci_sab, puttalam, 0.87).
cutoff(sci_sab, anuradhapura, 0.87).
cutoff(sci_sab, polonnaruwa, 0.83).
cutoff(sci_sab, badulla, 0.87).
cutoff(sci_sab, monaragala, 0.83).
cutoff(sci_sab, ratnapura, 0.87).
cutoff(sci_sab, kegalle, 0.87).
cutoff(ss_sab, colombo, 0.65).
cutoff(ss_sab, gampaha, 0.65).
cutoff(ss_sab, kalutara, 0.61).
cutoff(ss_sab, kandy, 0.61).
cutoff(ss_sab, matale, 0.57).
cutoff(ss_sab, nuwara_eliya, 0.57).
cutoff(ss_sab, galle, 0.61).
cutoff(ss_sab, matara, 0.57).
cutoff(ss_sab, hambantota, 0.53).
cutoff(ss_sab, jaffna, 0.53).
cutoff(ss_sab, kilinochchi, 0.49).
cutoff(ss_sab, mannar, 0.49).
cutoff(ss_sab, vavuniya, 0.49).
cutoff(ss_sab, mullaitivu, 0.49).
cutoff(ss_sab, batticaloa, 0.53).
cutoff(ss_sab, ampara, 0.53).
cutoff(ss_sab, trincomalee, 0.53).
cutoff(ss_sab, kurunegala, 0.61).
cutoff(ss_sab, puttalam, 0.57).
cutoff(ss_sab, anuradhapura, 0.57).
cutoff(ss_sab, polonnaruwa, 0.53).
cutoff(ss_sab, badulla, 0.57).
cutoff(ss_sab, monaragala, 0.53).
cutoff(ss_sab, ratnapura, 0.57).
cutoff(ss_sab, kegalle, 0.57).
cutoff(geo_sab, colombo, 1.00).
cutoff(geo_sab, gampaha, 1.00).
cutoff(geo_sab, kalutara, 0.96).
cutoff(geo_sab, kandy, 0.96).
cutoff(geo_sab, matale, 0.92).
cutoff(geo_sab, nuwara_eliya, 0.92).
cutoff(geo_sab, galle, 0.96).
cutoff(geo_sab, matara, 0.92).
cutoff(geo_sab, hambantota, 0.88).
cutoff(geo_sab, jaffna, 0.88).
cutoff(geo_sab, kilinochchi, 0.84).
cutoff(geo_sab, mannar, 0.84).
cutoff(geo_sab, vavuniya, 0.84).
cutoff(geo_sab, mullaitivu, 0.84).
cutoff(geo_sab, batticaloa, 0.88).
cutoff(geo_sab, ampara, 0.88).
cutoff(geo_sab, trincomalee, 0.88).
cutoff(geo_sab, kurunegala, 0.96).
cutoff(geo_sab, puttalam, 0.92).
cutoff(geo_sab, anuradhapura, 0.92).
cutoff(geo_sab, polonnaruwa, 0.88).
cutoff(geo_sab, badulla, 0.92).
cutoff(geo_sab, monaragala, 0.88).
cutoff(geo_sab, ratnapura, 0.92).
cutoff(geo_sab, kegalle, 0.92).
cutoff(sci_way, colombo, 1.00).
cutoff(sci_way, gampaha, 1.00).
cutoff(sci_way, kalutara, 0.96).
cutoff(sci_way, kandy, 0.96).
cutoff(sci_way, matale, 0.92).
cutoff(sci_way, nuwara_eliya, 0.92).
cutoff(sci_way, galle, 0.96).
cutoff(sci_way, matara, 0.92).
cutoff(sci_way, hambantota, 0.88).
cutoff(sci_way, jaffna, 0.88).
cutoff(sci_way, kilinochchi, 0.84).
cutoff(sci_way, mannar, 0.84).
cutoff(sci_way, vavuniya, 0.84).
cutoff(sci_way, mullaitivu, 0.84).
cutoff(sci_way, batticaloa, 0.88).
cutoff(sci_way, ampara, 0.88).
cutoff(sci_way, trincomalee, 0.88).
cutoff(sci_way, kurunegala, 0.96).
cutoff(sci_way, puttalam, 0.92).
cutoff(sci_way, anuradhapura, 0.92).
cutoff(sci_way, polonnaruwa, 0.88).
cutoff(sci_way, badulla, 0.92).
cutoff(sci_way, monaragala, 0.88).
cutoff(sci_way, ratnapura, 0.92).
cutoff(sci_way, kegalle, 0.92).
cutoff(agri_way, colombo, 1.05).
cutoff(agri_way, gampaha, 1.05).
cutoff(agri_way, kalutara, 1.01).
cutoff(agri_way, kandy, 1.01).
cutoff(agri_way, matale, 0.97).
cutoff(agri_way, nuwara_eliya, 0.97).
cutoff(agri_way, galle, 1.01).
cutoff(agri_way, matara, 0.97).
cutoff(agri_way, hambantota, 0.93).
cutoff(agri_way, jaffna, 0.93).
cutoff(agri_way, kilinochchi, 0.89).
cutoff(agri_way, mannar, 0.89).
cutoff(agri_way, vavuniya, 0.89).
cutoff(agri_way, mullaitivu, 0.89).
cutoff(agri_way, batticaloa, 0.93).
cutoff(agri_way, ampara, 0.93).
cutoff(agri_way, trincomalee, 0.93).
cutoff(agri_way, kurunegala, 1.01).
cutoff(agri_way, puttalam, 0.97).
cutoff(agri_way, anuradhapura, 0.97).
cutoff(agri_way, polonnaruwa, 0.93).
cutoff(agri_way, badulla, 0.97).
cutoff(agri_way, monaragala, 0.93).
cutoff(agri_way, ratnapura, 0.97).
cutoff(agri_way, kegalle, 0.97).
cutoff(mgmt_way, colombo, 1.20).
cutoff(mgmt_way, gampaha, 1.20).
cutoff(mgmt_way, kalutara, 1.16).
cutoff(mgmt_way, kandy, 1.16).
cutoff(mgmt_way, matale, 1.12).
cutoff(mgmt_way, nuwara_eliya, 1.12).
cutoff(mgmt_way, galle, 1.16).
cutoff(mgmt_way, matara, 1.12).
cutoff(mgmt_way, hambantota, 1.08).
cutoff(mgmt_way, jaffna, 1.08).
cutoff(mgmt_way, kilinochchi, 1.04).
cutoff(mgmt_way, mannar, 1.04).
cutoff(mgmt_way, vavuniya, 1.04).
cutoff(mgmt_way, mullaitivu, 1.04).
cutoff(mgmt_way, batticaloa, 1.08).
cutoff(mgmt_way, ampara, 1.08).
cutoff(mgmt_way, trincomalee, 1.08).
cutoff(mgmt_way, kurunegala, 1.16).
cutoff(mgmt_way, puttalam, 1.12).
cutoff(mgmt_way, anuradhapura, 1.12).
cutoff(mgmt_way, polonnaruwa, 1.08).
cutoff(mgmt_way, badulla, 1.12).
cutoff(mgmt_way, monaragala, 1.08).
cutoff(mgmt_way, ratnapura, 1.12).
cutoff(mgmt_way, kegalle, 1.12).
