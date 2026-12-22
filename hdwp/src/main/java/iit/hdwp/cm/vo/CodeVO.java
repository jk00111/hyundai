package iit.hdwp.cm.vo;

import java.util.List;


public class CodeVO extends CommonVO {

    private String code            ; /* 공통코드                 VARCHAR2(3)    */
    private String codeName        ; /* 코드명                   VARCHAR2(100)  */
    private String useFlag         ; /* 사용여부                 VARCHAR2(1)    */
    private Integer   dispOrder    ; /* 정렬순서                 NUMBER(22)     */
    private String preCode         ; /* 공통코드                 VARCHAR2(3)    */
    private String comDesc         ; /* 기타                     VARCHAR2(50)   */
    private String exCode1         ; /* 여분코드1           VARCHAR2(20)   */
    private String exCode2         ; /* 여분코드2           VARCHAR2(20)   */
    private List<CodeVO> list;

    private String complainIdx ;
    private String tkawyIdx ;

    private String comCdNo, comCdNm;

	/**
	 * @return the tkawyIdx
	 */
	public String getTkawyIdx() {
		return tkawyIdx;
	}
	/**
	 * @param tkawyIdx the tkawyIdx to set
	 */
	public void setTkawyIdx(String tkawyIdx) {
		this.tkawyIdx = tkawyIdx;
	}
	/**
	 * @return the complainIdx
	 */
	public String getComplainIdx() {
		return complainIdx;
	}
	/**
	 * @param complainIdx the complainIdx to set
	 */
	public void setComplainIdx(String complainIdx) {
		this.complainIdx = complainIdx;
	}
	/**
	 * @return the list
	 */
	public List<CodeVO> getList() {
		return list;
	}
	/**
	 * @param list the list to set
	 */
	public void setList(List<CodeVO> list) {
		this.list = list;
	}
	/**
	 * @return the code
	 */
	public String getCode() {
		return code;
	}
	/**
	 * @param code the code to set
	 */
	public void setCode(String code) {
		this.code = code;
	}
	/**
	 * @return the codeName
	 */
	public String getCodeName() {
		return codeName;
	}
	/**
	 * @param codeName the codeName to set
	 */
	public void setCodeName(String codeName) {
		this.codeName = codeName;
	}
	/**
	 * @return the useFlag
	 */
	public String getUseFlag() {
		return useFlag;
	}
	/**
	 * @param useFlag the useFlag to set
	 */
	public void setUseFlag(String useFlag) {
		this.useFlag = useFlag;
	}
	/**
	 * @return the dispOrder
	 */
	public Integer getDispOrder() {
		return dispOrder;
	}
	/**
	 * @param dispOrder the dispOrder to set
	 */
	public void setDispOrder(Integer dispOrder) {
		this.dispOrder = dispOrder;
	}
	/**
	 * @return the preCode
	 */
	public String getPreCode() {
		return preCode;
	}
	/**
	 * @param preCode the preCode to set
	 */
	public void setPreCode(String preCode) {
		this.preCode = preCode;
	}
	/**
	 * @return the comDesc
	 */
	public String getComDesc() {
		return comDesc;
	}
	/**
	 * @param comDesc the comDesc to set
	 */
	public void setComDesc(String comDesc) {
		this.comDesc = comDesc;
	}
	/**
	 * @return the exCode1
	 */
	public String getExCode1() {
		return exCode1;
	}
	/**
	 * @param exCode1 the exCode1 to set
	 */
	public void setExCode1(String exCode1) {
		this.exCode1 = exCode1;
	}
	/**
	 * @return the exCode2
	 */
	public String getExCode2() {
		return exCode2;
	}
	/**
	 * @param exCode2 the exCode2 to set
	 */
	public void setExCode2(String exCode2) {
		this.exCode2 = exCode2;
	}
	/**
	 * @return the comCdNo
	 */
	public String getComCdNo() {
		return comCdNo;
	}
	/**
	 * @param comCdNo the comCdNo to set
	 */
	public void setComCdNo(String comCdNo) {
		this.comCdNo = comCdNo;
	}
	/**
	 * @return the comCdNm
	 */
	public String getComCdNm() {
		return comCdNm;
	}
	/**
	 * @param comCdNm the comCdNm to set
	 */
	public void setComCdNm(String comCdNm) {
		this.comCdNm = comCdNm;
	}


}
