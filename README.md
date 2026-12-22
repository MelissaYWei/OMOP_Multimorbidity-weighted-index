# OMOP_Multimorbidity-weighted-index
This repository contains code for the OMOP CDM version of the multimorbidity-weighted index (eMWI) developed by Dr. Melissa Y. Wei at the David Geffen School of Medicine at the University of California, Los Angeles.

**Description of eMWI in OMOP**
The EHR-based multimorbidity-weighted index (eMWI) developed by Melissa Wei is a measure of multimorbidity built for EHR data in the OMOP common data model. The index is a comprehensive and patient-centered measure of multimorbidity/comorbidity, including 76 chronic conditions weighted to impact on physical functioning. It has been previously built for claims and EHR data, and this version in OMOP allows for its continued use in large harmonized EHR datasets such as the National Clinical Cohort Collaborative (N3C), University of California (UC), and VA datasets. 

More information on the eMWI in OMOP has been published here: Wei MY, Kang AJ, Klomhaus AM, et al. Computable phenotypes for multimorbidity measurement: development and implementation of a new electronic health record-based multimorbidity-weighted index for harmonized Observational Medical Outcomes Partnership data. J Am Med Inform Assoc. 2026;33(12):2215-2223. doi:10.1093/jamia/ocag161

**Info on code**
The code for eMWI includes algorithms for condition case ascertainment for each of the 76 chronic conditions in the index. Algorithms range from simple code lists to more complicated conditional logic involving dates, medications, and laboratory domains. The code (across two files) includes all relevant codes and algorithm logic to ascertain case yes/no, weights to assign to each condition, and a summation procedure to calculate one eMWI score for each individual in the researcher-specified cohort. 

Users will need to alter code to match their desired cohort inclusion criteria and dates (years) in which to search for chronic conditions. Longer lookback periods allow for more comprehensive capture of chronic condition burden, and MWI conditions are carried forward as cases once diagnosed. The exception is three reversible conditions (peptic ulcer, cataract, and interstitial cystitis) for which diagnosis must be in the most recent one year. 

Code was developed in the University of California Health Data Warehouse (UCHDW) Databricks environment using a dialect called Databricks SQL (based on the ANSI SQL standard). This dialect builds upon and extends Spark SQL. Implementation in other OMOP datasets may require SQL dialect translation, and the SqlRender package in R (https://github.com/OHDSI/SqlRender), provided by OHDSI, can be used to convert between SQL dialects.

**Use permissions**

The Multimorbidity-Weighted Index (MWI) was developed by Melissa Y. Wei, MD, MPH, MS. 
Software implementation and dissemination infrastructure were developed by the MWI team, including Ashley Kang, Arseniy Vasilyev, Anne Wang, Lucia Chen, and Alexandra Klomhaus. 
Please cite associated MWI publications and acknowledge use of the official MWI codebase in manuscripts, presentations, and other dissemination products.

Wei MY, Kang AJ, Klomhaus AM, et al. Computable phenotypes for multimorbidity measurement: development and implementation of a new electronic health record-based multimorbidity-weighted index for harmonized Observational Medical Outcomes Partnership data. J Am Med Inform Assoc. 2026;33(12):2215-2223. doi:10.1093/jamia/ocag161

# Terms of Use
This repository, code, algorithms, documentation, and associated materials are provided for research and academic use only. Unauthorized redistribution, modification, sublicensing, or commercial use without prior written permission is prohibited. Please retain all copyright and citation notices in derivative works or shared copies.

# Contact 
For substantial methodological adaptations, implementation support, or collaborative opportunities, please contact: 

Melissa Y. Wei, MD, MPH, MS
UCLA Division of General Internal Medicine & Health Services Research
VA Greater Los Angeles Healthcare System
mywei[at]mednet.ucla.edu

