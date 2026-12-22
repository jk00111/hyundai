package iit.hdwp.sc.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.cm.dao.Cm06DAO;
import iit.hdwp.cm.dao.Cm11DAO;
import iit.hdwp.sc.dao.Sc01DAO;
import iit.hdwp.sc.service.Sc01Service;
import iit.hdwp.sc.vo.Sc01ImgVO;
import iit.hdwp.sc.vo.Sc01VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.egov.EgovProperties;
import iit.hdwp.util.egov.file.EgovFileUploadUtil;
import iit.hdwp.util.egov.file.EgovFileWizDeleteUtil;
import iit.hdwp.util.egov.file.EgovFormBasedFileUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class Sc01ServiceImpl extends EgovAbstractServiceImpl implements Sc01Service {

	@Autowired
	private Sc01DAO sc01DAO;

	@Autowired
	private Cm11DAO cm11DAO;

	@Autowired
	private Cm06DAO cm06DAO;

	@Override
	public Sc01VO selectCheckListDetail(EgovMap map) throws Exception {
		return sc01DAO.selectCheckListDetail(map);
	}

	@Override
	public List<Sc01VO> selectChekTyCdCombo(EgovMap map) throws Exception {
		return sc01DAO.selectChekTyCdCombo(map);
	}

	@Override
	public List<Sc01VO> babyselectChekTyCdCombo(EgovMap map) throws Exception {
		return sc01DAO.babyselectChekTyCdCombo(map);
	}

	@Override
	public List<Sc01VO> nobabyselectChekTyCdCombo(EgovMap map) throws Exception {
		return sc01DAO.nobabyselectChekTyCdCombo(map);
	}

	@Override
	public List<Sc01VO> selectCheckListItems(EgovMap map) throws Exception {
		return sc01DAO.selectCheckListItems(map);
	}

	@Override
	public List<Sc01VO> selectChekItmScoreCombo(EgovMap map) throws Exception {
		return sc01DAO.selectChekItmScoreCombo(map);
	}

	@Override
	public Sc01ImgVO chekLstFileUpload(Sc01ImgVO sc01ImgVO) throws Exception {
		String stordFilePath = EgovProperties.getProperty("Globals.wizFileStorePath");

		sc01ImgVO = EgovFileUploadUtil.wizUploadFiles(sc01ImgVO, stordFilePath, "wiz",  99999999);

		sc01ImgVO.setChekImgPathNm(sc01ImgVO.getChekImgPathNm().replace(EgovFormBasedFileUtil.SEPERATOR, "/"));
		int value = sc01DAO.insertChekLstFile(sc01ImgVO);
		sc01ImgVO.setImgFile(null);

		return sc01ImgVO;
	}

	@Override
	public Sc01ImgVO selectChekLstFile(EgovMap map) throws Exception {
		return sc01DAO.selectChekLstFile(map);
	}

	@Override
	public int deleteChekLstFile(Sc01ImgVO sc01ImgVO) throws Exception {
		String stordFilePath = EgovProperties.getProperty("Globals.wizFileStorePath");
		boolean bol = EgovFileWizDeleteUtil.wizDeleteFiles(stordFilePath, sc01ImgVO);
		EgovMap egovMap = CommonUtil.voToEgovMap(sc01ImgVO);
		int value = sc01DAO.deleteChekLstFile(egovMap);
		return value;
	}

	@Override
	public boolean sc0101ICheckInsert(EgovMap map) throws Exception {
		String count = sc01DAO.sc0101ICheckInsert(map);
		boolean value = false;
		if(Integer.parseInt(count) > 0)
			value = true;
		return value;
	}

	@Override
	public int sc0101IInsert(EgovMap map) throws Exception {
		int value = 0;
		//sms 저장
		map.put("smsId", cm06DAO.smsInfoSave(map));

		value = sc01DAO.tbHschk004HInsert(map);
		//TB_HSCHK008D INSERT → 점검수행진행단계정보 (A넣기)
		value = sc01DAO.tbHschk008DInsert(map);
		//TB_HSCHK009D INSERT
		if(map.get("saveSc01VOLst") != null)
			value = sc01DAO.tbHschk009DInsert(map);

		return value;
	}

	@Override
	public List<Sc01VO> selectChekLstList(EgovMap map) throws Exception {
		return sc01DAO.selectChekLstList(map);
	}

	@Override
	public List<Sc01VO> nochdSelectChekLstList(EgovMap map) throws Exception {
		return sc01DAO.nochdSelectChekLstList(map);
	}

	@Override
	public List<Sc01VO> selectTbHschk004HList(EgovMap map) throws Exception {
		return sc01DAO.selectTbHschk004HList(map);
	}

	@Override
	public int insertTbHschk008DConfirm(EgovMap map) throws Exception {
        String saveType = null;
		//저장여부
        if (map.get("saveType") != null) {
            saveType = (String)map.get("saveType");
        }

        if(saveType.equals("N")) {
            map.put("smsId", cm06DAO.smsInfoSave(map));
        }

		if(saveType.equals("I")) {
            sc0101IInsert(map);
        }
        if(saveType.equals("U")) {
            sc0101IUpdate(map);
        }
		//TB_HSCHK008D INSERT → 점검수행진행단계정보 확정
		int value = sc01DAO.insertTbHschk008DConfirm(map);
		return value;
	}

	@Override
	public int sc0101IUpdate(EgovMap map) throws Exception {
		int value = 0;
		//점검일자 변경(화면에서 점검일자를 바꾼 경우에만 orgChekDt가 넘어온다)
		if(map.get("orgChekDt") != null)
			sc01DAO.updateCheckListChekDt(map);
		//sms 저장
		map.put("smsId", cm06DAO.smsInfoSave(map));
		//TB_HSCHK009D UPDATE
		if(map.get("saveSc01VOLst") != null)
			value = sc01DAO.tbHschk009DUpdate(map);
		//수검자 update
		value = sc01DAO.updateTbHschk004HConfirm(map);
		return value;
	}

	@Override
	public int sc0101IApprSave(EgovMap map) throws Exception {
		int value = 0;
		//sms 저장
		map.put("smsId", cm06DAO.smsInfoSave(map));
		//apprId
		map.put("apprId", cm11DAO.apprLineDtlSave(map));
		value = sc01DAO.tbHschk004HApprIdUpdate(map);

		//개선사항 수정이 있을경우 UPDATE
		if(map.get("saveSc01VOLst") != null && "update".equals(map.get("saveType")))
			value = sc01DAO.tbHschk009DUpdate(map);

		//TB_HSCHK008D INSERT → 점검수행진행단계정보 확정 (협력사 점검일 경우!)
		//브랜드 점검은 확정에서 이미 처리됨
		if(map.get("chekTyCd").equals("G01"))
			value = sc01DAO.insertTbHschk008DConfirm(map);
		return value;
	}

	@Override
	public List<Sc01VO> selectChekUserList(EgovMap map) throws Exception {
		return sc01DAO.selectChekUserList(map);
	}

	@Override
	public List<Sc01ImgVO> selectChekLstFileList(EgovMap map) throws Exception {
		return sc01DAO.selectChekLstFileList(map);
	}

	@Override
	public EgovMap selectMbChekLstInfo(EgovMap map) throws Exception {
		return sc01DAO.selectMbChekLstInfo(map);
	}

	@Override
	public int saveChekImgExplnDesc(EgovMap map) throws Exception {
		int check = 0;
		check = sc01DAO.insertChekLstFile2(map);
		check = sc01DAO.saveChekImgExplnDesc(map);
		return check;
	}

	@Override
	public EgovMap selectTbHschkAppr(EgovMap map) throws Exception {
		return sc01DAO.selectTbHschkAppr(map);
	}

	@Override
	public EgovMap sc0101ICheckCcnfm(EgovMap map) throws Exception {
		EgovMap eMap = sc01DAO.sc0101ICheckCcnfm(map);
		if(eMap == null)
			eMap = new EgovMap();
		return eMap;
	}

	@Override
	public List<Sc01VO> selectGchekUserList(EgovMap map) throws Exception {
		return sc01DAO.selectGchekUserList(map);
	}

	@Override
	public int deleteCheckList(EgovMap map) throws Exception {
		//문자, 결재 삭제
		cm11DAO.apprLineDtlAllDelete(map);
		cm06DAO.smsInfoAllDelete(map);

		//체크리스트 이미지 리스트들 조회 → 있을경우 삭제
		List<EgovMap> list = sc01DAO.selectChekLstFileTotalList(map);
		if(list != null && list.size() > 0) {
			for(EgovMap sImg : list) {
				Sc01ImgVO imgVO = (Sc01ImgVO) CommonUtil.mapToObject(sImg, Sc01ImgVO.class);
				deleteChekLstFile(imgVO);
			}
		}
		//체크리스트 정보들 삭제 TB_HSCHK012D(img), TB_HSCHK008D(state), TB_HSCHK009D(chckItm), TB_HSCHK004H(info)
		sc01DAO.deleteCheckList(map);
		return 1;
	}

	@Override
	public List<Sc01VO> checkListCount(EgovMap egovMap) throws Exception {
		return sc01DAO.checkListCount(egovMap);
	}

	@Override
	public int updateFileInfo(EgovMap map) throws Exception {
		return sc01DAO.updateFileInfo(map);
	}

	@Override
	public List<Sc01VO> getItemNumBychekTyCd(EgovMap map)  throws Exception {
		return  sc01DAO.getItemNumBychekTyCd(map);
	}
}
