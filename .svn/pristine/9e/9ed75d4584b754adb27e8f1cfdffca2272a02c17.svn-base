package iit.hdLims.cm.service.impl;

import java.util.HashMap;
import java.util.List;

import iit.hdLims.cm.dao.Cm02DAO;
import iit.hdLims.cm.service.Cm02Service;
import iit.hdLims.util.egov.file.EgovFormBasedFileVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.egov.EgovProperties;
import iit.hdLims.util.egov.file.EgovFileUploadUtil;
import iit.hdLims.util.egov.file.EgovFormBasedFileUtil;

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
	public String selectFileKey(EgovMap map) throws Exception {
		return cm02DAO.selectFileKey(map);
	}

	@Override
	public EgovFormBasedFileVO fileUpload(MultipartHttpServletRequest request,
			HashMap<String, Object> param) throws Exception {

		String fileId = (String) param.get("fileId");
		String fileSe = (String) param.get("fileSe");
		String stordFilePath = null;

		if("LM01".equals(fileSe)){
			stordFilePath = EgovProperties.getProperty("Globals.fileStorePathLabel");
		}else{
			stordFilePath = EgovProperties.getProperty("Globals.fileStorePath");
		}

		List<EgovFormBasedFileVO> fileList = EgovFileUploadUtil.uploadFiles(request, stordFilePath, fileSe,  99999999);
		EgovMap egovMap = CommonUtil.voToEgovMap(fileList.get(0));
		egovMap.putAll(param);
		egovMap.put("fileMask", fileList.get(0).getServerSubPath()+EgovFormBasedFileUtil.SEPERATOR + fileList.get(0).getPhysicalName());
		int fileItemSeq = cm02DAO.insertFile(egovMap);

		EgovFormBasedFileVO fileVo = fileList.get(0);
		fileVo.setFileId(Integer.parseInt(fileId));
		fileVo.setPhysicalName(fileVo.getPhysicalName());
		fileVo.setFileMask(fileVo.getServerSubPath()+EgovFormBasedFileUtil.SEPERATOR + fileVo.getPhysicalName());
		return fileVo;
	}

	@Override
	public String selectReportName(Integer param) throws Exception{
		return cm02DAO.selectReportName(param);
	}

}
