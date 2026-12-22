package iit.hdLims.cm.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class FarmPlantVO {

    private Integer   farmPlantCd  ; /* 농장코드                 NUMBER(22)     */
    private String farmPlantNm     ; /* 농장명                   VARCHAR2(50)   */
    private String addrs           ; /* 농장주소                 VARCHAR2(50)   */
    private String etc             ; /* 비고                     VARCHAR2(1000) */
    private String useAt           ; /* 거래여부_Y사용           VARCHAR2(1)    */
    private Integer   fileId       ; /* 첨부파일ID               NUMBER(22)     */
    private String delYn           ; /*                          VARCHAR2(1)    */

	/**
	 * @return the farmPlantCd
	 */
	public Integer getFarmPlantCd() {
		return farmPlantCd;
	}
	/**
	 * @param farmPlantCd the farmPlantCd to set
	 */
	public void setFarmPlantCd(Integer farmPlantCd) {
		this.farmPlantCd = farmPlantCd;
	}
	/**
	 * @return the farmPlantNm
	 */
	public String getFarmPlantNm() {
		return farmPlantNm;
	}
	/**
	 * @param farmPlantNm the farmPlantNm to set
	 */
	public void setFarmPlantNm(String farmPlantNm) {
		this.farmPlantNm = farmPlantNm;
	}
	/**
	 * @return the addrs
	 */
	public String getAddrs() {
		return addrs;
	}
	/**
	 * @param addrs the addrs to set
	 */
	public void setAddrs(String addrs) {
		this.addrs = addrs;
	}
	/**
	 * @return the etc
	 */
	public String getEtc() {
		return etc;
	}
	/**
	 * @param etc the etc to set
	 */
	public void setEtc(String etc) {
		this.etc = etc;
	}
	/**
	 * @return the useAt
	 */
	public String getUseAt() {
		return useAt;
	}
	/**
	 * @param useAt the useAt to set
	 */
	public void setUseAt(String useAt) {
		this.useAt = useAt;
	}
	/**
	 * @return the fileId
	 */
	public Integer getFileId() {
		return fileId;
	}
	/**
	 * @param fileId the fileId to set
	 */
	public void setFileId(Integer fileId) {
		this.fileId = fileId;
	}
	/**
	 * @return the delYn
	 */
	public String getDelYn() {
		return delYn;
	}
	/**
	 * @param delYn the delYn to set
	 */
	public void setDelYn(String delYn) {
		this.delYn = delYn;
	}



}
