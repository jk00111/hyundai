package iit.hdwp.cm.service.impl;

import iit.hdwp.cm.dao.Cm02DAO;
import iit.hdwp.cm.service.Cm02Service;
import iit.hdwp.in.vo.In02VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.egov.EgovProperties;
import iit.hdwp.util.egov.file.EgovFileUploadUtil;
import iit.hdwp.util.egov.file.EgovFormBasedFileUtil;
import iit.hdwp.util.egov.file.EgovFormBasedFileVO;

import java.util.HashMap;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm02ServiceImpl extends EgovAbstractServiceImpl implements Cm02Service {

	@Autowired
	private Cm02DAO cm02DAO;

	@Override
	public List<EgovFormBasedFileVO> selectFileList(EgovMap map) throws Exception{
		return cm02DAO.selectFileList(map);
	}

	@Override
	public EgovFormBasedFileVO selectFile(EgovMap map) throws Exception {
		return cm02DAO.selectFile(map);
	}

	@Override
	public int fileSaveInfo(EgovMap map) throws Exception {
		return cm02DAO.insertFile(map);
	}

	@Override
	public void deleteFile(EgovMap map) throws Exception {
		cm02DAO.deleteFile(map);
	}

	@Override
	public String selectFileKey() throws Exception {
		return cm02DAO.selectFileKey();
	}

	@Override
	public EgovFormBasedFileVO fileUpload(MultipartHttpServletRequest request,
			HashMap<String, Object> param) throws Exception {
		String fileId = (String) param.get("fileId");
		String fileSe = (String) param.get("fileSe");
		String stordFilePath = EgovProperties.getProperty("Globals.fileStorePath");
		List<EgovFormBasedFileVO> fileList = EgovFileUploadUtil.uploadFiles(request, stordFilePath, fileSe,  99999999);
		EgovMap egovMap = CommonUtil.voToEgovMap(fileList.get(0));
		egovMap.putAll(param);
		egovMap.put("fileMask", fileList.get(0).getServerSubPath()+EgovFormBasedFileUtil.SEPERATOR + fileList.get(0).getPhysicalName());
		//System.out.println(fileList.get(0).getServerSubPath()+EgovFormBasedFileUtil.SEPERATOR + fileList.get(0).getPhysicalName());
		int fileItemSeq = cm02DAO.insertFile(egovMap);
		EgovFormBasedFileVO fileVo = fileList.get(0);
		fileVo.setFileId(Integer.parseInt(fileId));
		fileVo.setPhysicalName(fileVo.getPhysicalName());
		fileVo.setFileMask(fileVo.getServerSubPath()+EgovFormBasedFileUtil.SEPERATOR + fileVo.getPhysicalName());
		return fileVo;
	}

 	@Override
	public List<In02VO> selectLawordListMain(EgovMap map) {
		return cm02DAO.selectLawordListMain(map);
	}

	@Override
	public List<String> selectPopList() throws Exception{
		return cm02DAO.selectPopList();
	}

	@Override
	public List<String> selectEdcPopList() throws Exception{
		return cm02DAO.selectEdcPopList();
	}

	@Override
	public String selectReportName(Integer param) throws Exception{
		return cm02DAO.selectReportName(param);
	}

}
