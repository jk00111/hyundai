package iit.hdLims.om.service;

import iit.hdLims.cm.vo.CodeVO;
import iit.hdLims.om.vo.Om10VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Om10Service {

	public List<Om10VO> selectOmMtlrClList(EgovMap map) throws Exception;

	public int omMtlrClSave(EgovMap map) throws Exception;

	public List<CodeVO> selectOmMtlrClCombo(EgovMap map) throws Exception;

	public List<Om10VO> selectHomsList(EgovMap map) throws Exception;

	public List<Om10VO> selectOmMtlrMstList(EgovMap map) throws Exception;

	public int omMtlrMstSave(EgovMap map) throws Exception;
}
