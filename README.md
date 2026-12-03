# The IFIT2–IFIT3 antiviral complex targets short 5’ untranslated regions on viral mRNAs for translation inhibition

Code by Brian A. Yee for the eCLIP processing in:

> Glasner DR, Todd C, Cook B, D'Urso A, Khosla S, Estrada E, Wagner JD, Bartels MD, Hung C-T, Ford PW, Prych J, Hatch KS, Yee BA, Ego KM, Liang Q, Holland SR, Case JB, Corbett KD, Diamond M, Lee B, Yeo GW, Herzik MA, Van Nostrand EL, Daugherty MD. The IFIT2–IFIT3 antiviral complex targets short 5’ untranslated regions on viral mRNAs for translation inhibition. *Nature Microbiology* (2025). https://doi.org/10.1038/s41564-025-02138-w (PMID 41093992, PMC12570964)

The author contributions list B.A.Y. under "conducted investigations". Formal analysis and visualization are credited to other authors. This repo holds the reference-building scripts and eCLIP pipeline manifests that made the BAMs used downstream. It does not hold the figure code.

## Data

| Accession | Content |
|---|---|
| GEO [GSE284636](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE284636) | eCLIP of VSV-infected Flp-In T-REx HEK293 cells (EV123–EV143, 42 samples) and MEFs (EV225–EV255, 45 samples). Processed files: chrVSV-only bigWigs (`*.pos/neg.bw.chrVSV.wig.bw`). |
| PDB 9MK9, EMD-48323 | cryo-EM structure (not part of this repo) |

## Contents

| File | Description | Feeds |
|---|---|---|
| `01_references/vsv_gmap/run_gmap_build.sh` | GMAP index of the VSV genome (`vsv.fa`, chrVSV, 11,918 nt) | VSV gene coordinates |
| `01_references/vsv_gmap/run_gmap.sh` | Aligns VSV mRNA sequences (`vsv_genes.fa`) to chrVSV to place N, P, M, G, GFP and L on the genome. These coordinates were used to hand-build the hg19+VSV CLIPper annotation. | CLIPper `hg19_VSV` species (peak calling); Fig. 4 gene positions (probable) |
| `01_references/hg19_vsv/star_index_with_VSV.sh` | STAR index of hg19 + chrVSV with GENCODE v19 junctions, as saved. In this form it built `star_index_with_VSV_2.4.0/` (STAR 2.4.0i, 27 Dec 2018), which no manifest uses (see Notes). | Methods "custom genome index ... VSV genome and ... hg19" (probable) |
| `01_references/hg19_vsv/star_index_with_VSV.as_used.sh` | Copy of the script above with only `--genomeDir star_index_with_VSV` restored, the command recorded in the used index's `genomeParameters.txt`. This is the build the 293T manifests use. STAR version unknown. | Methods "custom genome index ... VSV genome and ... hg19"; 293T eCLIP (probable) |
| `01_references/mm10_vsv/run_cat_mm10_and_vsv.sh`, `run_mm10_vsv_chrom_sizes.sh`, `run_star_index_with_VSV.qsub` | mm10 + chrVSV FASTA, chrom sizes and STAR index (GENCODE vM15 junctions) | Methods "custom genome index ... VSV genome and ... mm10"; MEF eCLIP |
| `01_references/mm10_vsv/clipper_annotation/*.sh` | Builds the CLIPper `mm10_vM15_VSV` species files by appending the chrVSV records of the hg19_VSV annotation to mm10 vM15 | MEF peak calling |
| `02_eclip_293T/batch{4,5,6}_create_manifests_from_tsv.ipynb` | Builds the eCLIP manifests from the shared sample sheet | 293T manifests |
| `02_eclip_293T/ECLIP_batch{4,5,6}_INPUT.yaml` | eCLIP manifests as run. batch4 = rep1 VSV-infected (EV123–EV129), batch5 = rep2 VSV-infected (EV130–EV136), batch6 = uninfected single replicate (EV137–EV143). batch4/5: eCLIP 0.4.0 `wf_encode_se_full_scatter` (June 2019). batch6: eCLIP 0.2.2 `wf_get_peaks_scatter_se` (Jan 2019). | Fig. 4a,b; Extended Data Fig. 4a,b; Extended Data Fig. 7a–c (upstream); GEO GSM8689634–GSM8689675 (probable) |
| `02_eclip_293T/jan2019_v0.2.2_settings/batch{4,5}_create_manifests_from_tsv.ipynb` | eCLIP 0.2.2 settings of the Jan 2019 batch4/5 run. These are notebook checkpoints re-saved on 14 Jan 2019, after the run had finished (by 2 Jan 2019), so they show the run's settings, not the exact notebook state that wrote its manifests. The Jan manifests themselves do not survive. That run's BAMs are the ones the co-author's downstream files point to (see Notes). | Fig. 4a,b; Extended Data Fig. 4a,b and 7a–c (probable, upstream) |
| `03_eclip_MEF/ECLIP_EV225_EV234_INPUT.yaml`, `ECLIP_EV235_EV244_INPUT.yaml`, `ECLIP_EV245_EV256_INPUT.yaml` | eCLIP 0.4.0 `wf_get_peaks_scatter_se` manifests (Apr 2020) for WT, Ifit2 KO and Ifit3a/b KO MEFs, mapped to mm10+VSV. CLIPper was swapped for a build with the `mm10_vM15_VSV` species (b972cef per the run README; d30ec17 per the folder README). | Fig. 4c,d; Extended Data Fig. 4c,d (upstream); GEO GSM8689676–GSM8689720 inputs (probable) |
| `03_eclip_MEF/pipeline_commands_EV230.txt` | The per-step commands the pipeline ran for one MEF pair (EV230), taken from the run log | Documentation of the MEF processing |

## Tools and versions (from run outputs)

| Tool | Version | Source |
|---|---|---|
| eCLIP pipeline (CWL/toil) | 0.4.0 (293T batch4/5, MEF); 0.2.2 (293T batch6) | `ECLIP_*_VERSION-*` marker files |
| STAR | 2.4.0i (batch4, batch5, MEF); 2.4.0j (batch6) | BAM `@PG` lines and `STARLog.out` |
| cutadapt | 1.14 (Python 2.7.13) | `*.metrics` |
| CLIPper | b972cef / d30ec17 (MEF); pipeline default (293T) | MEF run READMEs |
| Notebooks | Python 2 kernel (`urllib2`, `gspread`) | notebook imports |

The Methods say only "Standard processing of eCLIP data was performed as previously described[74]", with no versions.

## Co-author analyses (not included)

| Analysis | Co-author | Code |
|---|---|---|
| VSV coverage tracks normalized to total RNA (Fig. 4a–d), viral read fractions (Extended Data Fig. 4a,c), full-genome coverage (Extended Data Fig. 4b,d) | Eric L. Van Nostrand (formal analysis, visualization) | `eric_van_nostrand/clip/CLIPseq_analysis/Collaborations/VSV/infected_manifest*.txt`, `.../VSV/VSV_MEF_20200504/VSV_MEF_20200505.manifest.txt`, `.../VSV/InputPairingFi.txt` (input manifests). The plotting code was not found. |
| Input-normalized peaks and region-level enrichment (log10 p, log2 fold change > 3) for host transcripts (Extended Data Fig. 7a,b) | Eric L. Van Nostrand | `eric_van_nostrand/clip/CLIPseq_analysis/FINAL_scripts/Peak_input_normalization_wrapper.pl`, `overlap_peakfi_with_bam_PE.pl`, `compress_l2foldenrpeakfi.pl`, `eric_van_nostrand/clip/CLIPseq_analysis/Collaborations/VSV_allvsall/*.txt`. The region (5' end) classification code was not found. |
| Human gene coverage (H4C8, H2BC5, MRPL54; Extended Data Fig. 7c) | Eric L. Van Nostrand | Not found. Its likely inputs are the co-author's read-start bedGraphs (Oct 2019), made from the Jan 2019 batch4/5 BAMs, so the batch4/5 manifests and Jan settings notebooks are upstream of this panel (probable). |
| GEO bigWig conversion (`b2bw`, `bigWigToWig -chrom=chrVSV`, `wigToBigWig`) and the GEO submission | Eric L. Van Nostrand (GEO contact) | Not found |
| Cryo-EM, evolutionary analyses, reporter imaging, RT–qPCR, statistics (GraphPad Prism) | D.R.G., M.D.B., K.D.C., M.D.D. and others | Out of scope |

`eric_van_nostrand/` is git-ignored and holds symlinks only.

## Notes

- **Paths** point to TSCC storage (`/projects/ps-yeolab*`, `/home/bay001`). Notebook outputs were cleared. A Google Sheets key and a service-account key-file name in the manifest notebooks were replaced with `<REDACTED_...>` placeholders.
- **Data locations.** Raw FASTQs: 293T in `/tscc/projects/ps-yeolab4/seqdata/igm-storage1.ucsd.edu/181220_K00180_0734_BH2FYCBBXY_SR75_Combo/`, MEF in `/tscc/projects/ps-yeolab4/seqdata/20200110_EricVN_IFITliai_merged/`, both in SRA through GSE284636. 293T pipeline outputs: `/tscc/projects/ps-yeolab5/encore/processing/old_runs/batch4.20190612/`, `batch5.20190614/`, `batch6.20190102/` (`results/`). MEF pipeline outputs survive only in `/tscc/projects/ps-yeolab3/bay001/eric_ifit_vsv_clips.tar.gz` (`permanent_data/mm10_vsv/*/results/`).
- **Two runs of 293T batch4/5.** The first run used eCLIP 0.2.2 (Jan 2019, `batch4.20190102`). Its BAMs (`*.umi.r1TrTr.sorted.STARUnmapped.out.sorted.STARAligned.outSo.rmDupSo.bam`) are what the co-author's analysis manifests and bedGraphs point to, and they no longer exist. The rerun used eCLIP 0.4.0 (June 2019), and those BAMs survive. GEO 293T bigWigs match the surviving BAMs on chrVSV (Pearson r 0.998–0.9999). Their RPM denominators are 0.3–0.6% below the BAM mapped-read totals in every sample, and the batch6 (0.2.2) samples show the same offset. That points to the GEO conversion step, so the bigWigs cannot show which run they came from. The co-author's surviving chrVSV bigWigs from the Jan run (2 Jan 2019) give the same offset against GEO as the June BAMs (median GEO/Jan ratio 1.003361 for EV128 IP, 1.003858 for EV128 input, 1.003378 for EV123 IP; June 1.003356, 1.003837, 1.003380), so the two runs agree on chrVSV to within 0.002% and the choice of run does not change any VSV track. Both notebook versions are kept: the June ones made the surviving manifests, and the Jan ones record the settings of the BAMs the co-author's figure inputs use.
- **GEO MEF IP bigWigs do not come from these BAMs.** GEO MEF input bigWigs match the MEF input BAMs (r = 0.9999, denominators within 0.5%). The GEO MEF IP bigWigs have RPM denominators 72–81% of the IP BAM totals and correlate at r ≈ 0.93–0.95. The co-author likely reprocessed the IPs. The GEO processing text describes a different pipeline (umi_tools extract | cutadapt, repeat `--outFilterMultimapNmax 100`, `b2bw`) from the one these manifests ran (eCLIP 0.4.0, repeat `--outFilterMultimapNmax 30`, `makebigwigfiles`).
- **Sample identity (EV132).** `ECLIP_batch5_INPUT.yaml` gives EV132_CLIP (IFIT1 rep2 IP) the FASTQ `H1_IP_1_S66_L006_R1_001.fastq.gz`. That name says rep1, and no `H1_IP_2` FASTQ exists. The i5 index in the read headers is `GGCTCTGA`, which every rep2 IP on lane 6 shares. Rep1 IPs on lane 5 carry `ATAGAGGC`. The file is therefore the rep2 library under a core-assigned rep1 name. The manifest label (EV132 = rep2) and GEO GSM8689652 (`..._rep2`) are correct. The batch4 notebook notes the clash ("EVN125 and EVN132 both had Hiseq IDs of H1_IP_1") and splits files by lane. Exact 40-nt read overlap could not separate the libraries: shared prefixes were 2.3–3.7% for every pair tested, including within one library. Downstream users: batch5 run, co-author pair `EV125132`.
- **GEO label swap.** GSM8689688 is titled `MEF_INPUT-WT-NO-INF-B` but carries `EV233.*.bw` (the IP). GSM8689689 is titled `MEF_IP-WT-NO-INF-2-B` but carries `EV233_input.*.bw`. The file contents match their file names (EV233 input bigWig vs EV233_INPUT BAM: r = 1.0000). The GEO titles are swapped.
- **Unpublished samples.** The MEF manifest `ECLIP_EV245_EV256_INPUT.yaml` was run with two pairs that are not in GSE284636: EV253 (`IP-3KO-INF-2-B` / `INPUT-3KO-INF-B`) and EV256 (`IP-3KO-VSV-INF-3-B` / `INPUT-3KO-VSV-INF-B`). The first commit has the manifest as run. The second commit removes those two pairs. EV254 (published as GSM8689718) still uses `INPUT-3KO-INF-B` as its input, and that FASTQ is not in GEO.
- **hg19+VSV index script.** The saved `star_index_with_VSV.sh` is the 27 Dec 2018 rebuild into `star_index_with_VSV_2.4.0/` (STAR 2.4.0i per its `Log.out`), which no manifest uses. The index the manifests use, `star_index_with_VSV/`, was built on 26 Dec 2018 with the command recorded in the header of its `genomeParameters.txt` (same parameters, `--genomeDir star_index_with_VSV`). No build log survives, so its STAR version cannot be determined. Its `genomeParameters.txt` was hand-edited on 27 Dec 2018 (commented `###` header lines, including `### GstrandBit 32`, which STAR 2.4.0i does not write), likely so that STAR 2.4.0i could load an index built by a newer STAR. Its `Genome` file differs from the 2.4.0 rebuild. `star_index_with_VSV.as_used.sh` restores that `--genomeDir`.
- The VSV genome FASTA (`vsv.fa`) and gene sequences came from the Daugherty lab. GEO describes it as NC_001560.1 with GFP inserted between G and L.
- Not included: QC scripts (`eclip_qc`), host-only bigWig and track-hub notebooks (`isolate_*_chrs`, `maketrackhubs`) and `calculate_readnum.ipynb`. No published panel traces to them.

## License

See `LICENSE` (UC Regents, non-commercial use).
