package iit.hdLims.ar.vo;

import iit.hdLims.cm.vo.CommonVO;
import iit.hdLims.util.JacksonView;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonView;
/**
 * 실험 의뢰_시료
 * */
@JsonIgnoreProperties(ignoreUnknown=true)
public class ArSmpVO extends CommonVO {

	@JsonView(JacksonView.Pulbic.class)
	private String reqNo           ; /* 의뢰번호                 VARCHAR2(9)    */
	@JsonView(JacksonView.Pulbic.class)
	private String smpNo           ; /* 시료번호                 VARCHAR2(13)   */

    private Integer   smpQy        ; /* 시료량                   NUMBER(22)     */
    private String smpRm           ; /* 시료비고                 VARCHAR2(1000) */
    private String wisCd           ; /* WIS단품코드              VARCHAR2(200)  */
    private String prdlstCd        ; /* 식약처유형코드           VARCHAR2(14)   */
    private String prdlstNm        ; /* 식약처유형명             VARCHAR2(500)  */
    private Integer   lmFileId     ; /* 표시사항첨부파일ID       NUMBER(22)     */
    private String lmFilePop;
    private String shlifeDt        ; /* 유통기한                 VARCHAR2(10)   */
    private String packDt          ; /* 제조포장일               VARCHAR2(10)   */
    private String smpNm           ; /* 시료명                   VARCHAR2(200)  */
    private Integer   pBrandMstCd  ; /* P브랜드마스터코드        NUMBER(22)     */
    private String pBrandMstNm;
    private String pItemMnftNo     ; /* P품목제조신고보고번호    VARCHAR2(100)  */
    private String pLabelReqYn     ; /* P표시사항의뢰여부YN_Y의뢰VARCHAR2(1)    */
    private Integer   fFarmPlantCd ; /* F농장코드                NUMBER(22)     */
    private String fFarmPlantNm;
    private String fMkerNm         ; /* F생산자명                VARCHAR2(200)  */
    private String fEcoYn          ; /* F친환경여부YN_Y친환경    VARCHAR2(1)    */
    private String fTrtmtCrtfcNo   ; /* F취급자인증번호          VARCHAR2(100)  */
    private String fMakerCrtfcNo   ; /* F생산자인증번호          VARCHAR2(100)  */
    private Integer   mFarmFishCd  ; /* M양식장코드              NUMBER(22)     */
    private String mFarmFishNm;
    private String aPrcplantNm     ; /* A가공공장명              VARCHAR2(100)  */
    private String aSlthuNm        ; /* A도축장명                VARCHAR2(100)  */
    private String aIdntfcNo       ; /* A개체이력번호            VARCHAR2(100)  */
    private String aEcoYn          ; /* A친환경여부YN_Y친환경    VARCHAR2(1)    */
    private String aTrtmtCrtfcNo   ; /* A취급자인증번호          VARCHAR2(100)  */
    private String aMakerCrtfcNo   ; /* A생산자인증번호          VARCHAR2(100)  */
    private String smpJdg          ; /* 시료판정L11              VARCHAR2(6)    */

    private String rdmsId;
    private String smpUnit; // 시료단위 L37
    private String mnfct;   // 제조원
    private String smpEntpNm; // 시료 업체명 VARCHAR2(200)

	/**
	 * @return the smpEntpNm
	 */
	public String getSmpEntpNm() {
		return smpEntpNm;
	}
	/**
	 * @param smpEntpNm the smpEntpNm to set
	 */
	public void setSmpEntpNm(String smpEntpNm) {
		this.smpEntpNm = smpEntpNm;
	}
	/**
	 * @return the mnfct
	 */
	public String getMnfct() {
		return mnfct;
	}
	/**
	 * @param mnfct the mnfct to set
	 */
	public void setMnfct(String mnfct) {
		this.mnfct = mnfct;
	}
	/**
	 * @return the smpUnit
	 */
	public String getSmpUnit() {
		return smpUnit;
	}
	/**
	 * @param smpUnit the smpUnit to set
	 */
	public void setSmpUnit(String smpUnit) {
		this.smpUnit = smpUnit;
	}
	/**
	 * @return the smpNo
	 */
	public String getSmpNo() {
		return smpNo;
	}
	/**
	 * @param smpNo the smpNo to set
	 */
	public void setSmpNo(String smpNo) {
		this.smpNo = smpNo;
	}
	/**
	 * @return the smpQy
	 */
	public Integer getSmpQy() {
		return smpQy;
	}
	/**
	 * @param smpQy the smpQy to set
	 */
	public void setSmpQy(Integer smpQy) {
		this.smpQy = smpQy;
	}
	/**
	 * @return the smpRm
	 */
	public String getSmpRm() {
		return smpRm;
	}
	/**
	 * @param smpRm the smpRm to set
	 */
	public void setSmpRm(String smpRm) {
		this.smpRm = smpRm;
	}
	/**
	 * @return the wisCd
	 */
	public String getWisCd() {
		return wisCd;
	}
	/**
	 * @param wisCd the wisCd to set
	 */
	public void setWisCd(String wisCd) {
		this.wisCd = wisCd;
	}
	/**
	 * @return the prdlstCd
	 */
	public String getPrdlstCd() {
		return prdlstCd;
	}
	/**
	 * @param prdlstCd the prdlstCd to set
	 */
	public void setPrdlstCd(String prdlstCd) {
		this.prdlstCd = prdlstCd;
	}
	/**
	 * @return the prdlstNm
	 */
	public String getPrdlstNm() {
		return prdlstNm;
	}
	/**
	 * @param prdlstNm the prdlstNm to set
	 */
	public void setPrdlstNm(String prdlstNm) {
		this.prdlstNm = prdlstNm;
	}
	/**
	 * @return the lmFileId
	 */
	public Integer getLmFileId() {
		return lmFileId;
	}
	/**
	 * @param lmFileId the lmFileId to set
	 */
	public void setLmFileId(Integer lmFileId) {
		this.lmFileId = lmFileId;
	}
	/**
	 * @return the shlifeDt
	 */
	public String getShlifeDt() {
		return shlifeDt;
	}
	/**
	 * @param shlifeDt the shlifeDt to set
	 */
	public void setShlifeDt(String shlifeDt) {
		this.shlifeDt = shlifeDt;
	}
	/**
	 * @return the packDt
	 */
	public String getPackDt() {
		return packDt;
	}
	/**
	 * @param packDt the packDt to set
	 */
	public void setPackDt(String packDt) {
		this.packDt = packDt;
	}
	/**
	 * @return the reqNo
	 */
	public String getReqNo() {
		return reqNo;
	}
	/**
	 * @param reqNo the reqNo to set
	 */
	public void setReqNo(String reqNo) {
		this.reqNo = reqNo;
	}
	/**
	 * @return the smpNm
	 */
	public String getSmpNm() {
		return smpNm;
	}
	/**
	 * @param smpNm the smpNm to set
	 */
	public void setSmpNm(String smpNm) {
		this.smpNm = smpNm;
	}
	/**
	 * @return the pBrandMstCd
	 */
	public Integer getpBrandMstCd() {
		return pBrandMstCd;
	}
	/**
	 * @param pBrandMstCd the pBrandMstCd to set
	 */
	public void setpBrandMstCd(Integer pBrandMstCd) {
		this.pBrandMstCd = pBrandMstCd;
	}
	/**
	 * @return the pItemMnftNo
	 */
	public String getpItemMnftNo() {
		return pItemMnftNo;
	}
	/**
	 * @param pItemMnftNo the pItemMnftNo to set
	 */
	public void setpItemMnftNo(String pItemMnftNo) {
		this.pItemMnftNo = pItemMnftNo;
	}
	/**
	 * @return the pLabelReqYn
	 */
	public String getpLabelReqYn() {
		return pLabelReqYn;
	}
	/**
	 * @param pLabelReqYn the pLabelReqYn to set
	 */
	public void setpLabelReqYn(String pLabelReqYn) {
		this.pLabelReqYn = pLabelReqYn;
	}
	/**
	 * @return the fFarmPlantCd
	 */
	public Integer getfFarmPlantCd() {
		return fFarmPlantCd;
	}
	/**
	 * @param fFarmPlantCd the fFarmPlantCd to set
	 */
	public void setfFarmPlantCd(Integer fFarmPlantCd) {
		this.fFarmPlantCd = fFarmPlantCd;
	}
	/**
	 * @return the fMkerNm
	 */
	public String getfMkerNm() {
		return fMkerNm;
	}
	/**
	 * @param fMkerNm the fMkerNm to set
	 */
	public void setfMkerNm(String fMkerNm) {
		this.fMkerNm = fMkerNm;
	}
	/**
	 * @return the fEcoYn
	 */
	public String getfEcoYn() {
		return fEcoYn;
	}
	/**
	 * @param fEcoYn the fEcoYn to set
	 */
	public void setfEcoYn(String fEcoYn) {
		this.fEcoYn = fEcoYn;
	}
	/**
	 * @return the fTrtmtCrtfcNo
	 */
	public String getfTrtmtCrtfcNo() {
		return fTrtmtCrtfcNo;
	}
	/**
	 * @param fTrtmtCrtfcNo the fTrtmtCrtfcNo to set
	 */
	public void setfTrtmtCrtfcNo(String fTrtmtCrtfcNo) {
		this.fTrtmtCrtfcNo = fTrtmtCrtfcNo;
	}
	/**
	 * @return the fMakerCrtfcNo
	 */
	public String getfMakerCrtfcNo() {
		return fMakerCrtfcNo;
	}
	/**
	 * @param fMakerCrtfcNo the fMakerCrtfcNo to set
	 */
	public void setfMakerCrtfcNo(String fMakerCrtfcNo) {
		this.fMakerCrtfcNo = fMakerCrtfcNo;
	}
	/**
	 * @return the mFarmFishCd
	 */
	public Integer getmFarmFishCd() {
		return mFarmFishCd;
	}
	/**
	 * @param mFarmFishCd the mFarmFishCd to set
	 */
	public void setmFarmFishCd(Integer mFarmFishCd) {
		this.mFarmFishCd = mFarmFishCd;
	}
	/**
	 * @return the aPrcplantNm
	 */
	public String getaPrcplantNm() {
		return aPrcplantNm;
	}
	/**
	 * @param aPrcplantNm the aPrcplantNm to set
	 */
	public void setaPrcplantNm(String aPrcplantNm) {
		this.aPrcplantNm = aPrcplantNm;
	}
	/**
	 * @return the aSlthuNm
	 */
	public String getaSlthuNm() {
		return aSlthuNm;
	}
	/**
	 * @param aSlthuNm the aSlthuNm to set
	 */
	public void setaSlthuNm(String aSlthuNm) {
		this.aSlthuNm = aSlthuNm;
	}
	/**
	 * @return the aIdntfcNo
	 */
	public String getaIdntfcNo() {
		return aIdntfcNo;
	}
	/**
	 * @param aIdntfcNo the aIdntfcNo to set
	 */
	public void setaIdntfcNo(String aIdntfcNo) {
		this.aIdntfcNo = aIdntfcNo;
	}
	/**
	 * @return the aEcoYn
	 */
	public String getaEcoYn() {
		return aEcoYn;
	}
	/**
	 * @param aEcoYn the aEcoYn to set
	 */
	public void setaEcoYn(String aEcoYn) {
		this.aEcoYn = aEcoYn;
	}
	/**
	 * @return the aTrtmtCrtfcNo
	 */
	public String getaTrtmtCrtfcNo() {
		return aTrtmtCrtfcNo;
	}
	/**
	 * @param aTrtmtCrtfcNo the aTrtmtCrtfcNo to set
	 */
	public void setaTrtmtCrtfcNo(String aTrtmtCrtfcNo) {
		this.aTrtmtCrtfcNo = aTrtmtCrtfcNo;
	}
	/**
	 * @return the aMakerCrtfcNo
	 */
	public String getaMakerCrtfcNo() {
		return aMakerCrtfcNo;
	}
	/**
	 * @param aMakerCrtfcNo the aMakerCrtfcNo to set
	 */
	public void setaMakerCrtfcNo(String aMakerCrtfcNo) {
		this.aMakerCrtfcNo = aMakerCrtfcNo;
	}
	/**
	 * @return the smpJdg
	 */
	public String getSmpJdg() {
		return smpJdg;
	}
	/**
	 * @param smpJdg the smpJdg to set
	 */
	public void setSmpJdg(String smpJdg) {
		this.smpJdg = smpJdg;
	}
	/**
	 * @return the pBrandMstNm
	 */
	public String getpBrandMstNm() {
		return pBrandMstNm;
	}
	/**
	 * @param pBrandMstNm the pBrandMstNm to set
	 */
	public void setpBrandMstNm(String pBrandMstNm) {
		this.pBrandMstNm = pBrandMstNm;
	}
	/**
	 * @return the fFarmPlantNm
	 */
	public String getfFarmPlantNm() {
		return fFarmPlantNm;
	}
	/**
	 * @param fFarmPlantNm the fFarmPlantNm to set
	 */
	public void setfFarmPlantNm(String fFarmPlantNm) {
		this.fFarmPlantNm = fFarmPlantNm;
	}
	/**
	 * @return the mFarmFishNm
	 */
	public String getmFarmFishNm() {
		return mFarmFishNm;
	}
	/**
	 * @param mFarmFishNm the mFarmFishNm to set
	 */
	public void setmFarmFishNm(String mFarmFishNm) {
		this.mFarmFishNm = mFarmFishNm;
	}

	/**
	 * @return the lmFilePop
	 */
	public String getLmFilePop() {
		return lmFilePop;
	}
	/**
	 * @param lmFilePop the lmFilePop to set
	 */
	public void setLmFilePop(String lmFilePop) {
		this.lmFilePop = lmFilePop;
	}
	/**
	 * @return the rdmsId
	 */
	public String getRdmsId() {
		return rdmsId;
	}
	/**
	 * @param rdmsId the rdmsId to set
	 */
	public void setRdmsId(String rdmsId) {
		this.rdmsId = rdmsId;
	}

}
