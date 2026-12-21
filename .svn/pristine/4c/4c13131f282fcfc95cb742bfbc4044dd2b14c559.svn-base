package iit.hdLims.cm.service;

import iit.hdLims.util.egov.file.EgovFormBasedFileVO;

import java.util.HashMap;
import java.util.List;

import org.springframework.web.multipart.MultipartHttpServletRequest;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Cm02Service {

	public List<EgovFormBasedFileVO> selectFileList(EgovMap map) throws Exception;

	public EgovFormBasedFileVO selectFile(EgovMap map) throws Exception;

	public int fileSaveInfo(EgovMap map) throws Exception;

	public void deleteFile(EgovMap map) throws Exception;

	public String selectFileKey(EgovMap map) throws Exception;

	public EgovFormBasedFileVO fileUpload(MultipartHttpServletRequest request,
			HashMap<String, Object> param) throws Exception;

	public String selectReportName(Integer param) throws Exception;
}
