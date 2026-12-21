package iit.hdLims.sm.vo;

import java.util.List;

import iit.hdLims.cm.vo.CommonVO;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
@JsonIgnoreProperties(ignoreUnknown=true)
public class Sm04VO extends CommonVO {
    private String code  ; 
    private String codeName  ;
    private String useAt  ;
    private String comDesc  ;
    private String exCode1  ;
    private String exCode2  ;
    private String dispOrder  ;
    private String preCode  ;
    private String id  ;
    private List<Sm04VO> addList;
    private List<Sm04VO> editList;
    
    
	/**
	 * @return the id
	 */
	public String getId() {
		return id;
	}
	/**
	 * @param id the id to set
	 */
	public void setId(String id) {
		this.id = id;
	}
	/**
	 * @return the addList
	 */
	public List<Sm04VO> getAddList() {
		return addList;
	}
	/**
	 * @param addList the addList to set
	 */
	public void setAddList(List<Sm04VO> addList) {
		this.addList = addList;
	}
	/**
	 * @return the editList
	 */
	public List<Sm04VO> getEditList() {
		return editList;
	}
	/**
	 * @param editList the editList to set
	 */
	public void setEditList(List<Sm04VO> editList) {
		this.editList = editList;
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
	 * @return the dispOrder
	 */
	public String getDispOrder() {
		return dispOrder;
	}
	/**
	 * @param dispOrder the dispOrder to set
	 */
	public void setDispOrder(String dispOrder) {
		this.dispOrder = dispOrder;
	}
    
    
  
}
