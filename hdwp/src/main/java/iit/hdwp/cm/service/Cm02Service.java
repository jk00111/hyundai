package iit.hdwp.cm.service;

import iit.hdwp.in.vo.In02VO;
import iit.hdwp.util.egov.file.EgovFormBasedFileVO;

import java.util.HashMap;
import java.util.List;

import org.springframework.web.multipart.MultipartHttpServletRequest;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm02Service {

	public List<EgovFormBasedFileVO> selectFileList(EgovMap map) throws Exception;
	public List<String> selectPopList() throws Exception;

	public List<In02VO> selectLawordListMain(EgovMap map);

	public List<String> selectEdcPopList() throws Exception;

	public EgovFormBasedFileVO selectFile(EgovMap map) throws Exception;

	public int fileSaveInfo(EgovMap map) throws Exception;

	public void deleteFile(EgovMap map) throws Exception;

	public String selectFileKey() throws Exception;

	public EgovFormBasedFileVO fileUpload(MultipartHttpServletRequest request,
			HashMap<String, Object> param) throws Exception;

	public String selectReportName(Integer param) throws Exception;

}
