package iit.hdLims.ar.service.impl;

import java.util.List;

import iit.hdLims.ar.dao.Ar01DAO;
import iit.hdLims.ar.dao.Ar02DAO;
import iit.hdLims.ar.service.Ar02Service;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Ar02ServiceImpl extends EgovAbstractServiceImpl implements Ar02Service {

	@Autowired
	private Ar01DAO ar01DAO;

	@Autowired
	private Ar02DAO ar02DAO;

	@Override
	public int saveReqAssignCheck( ArReqVO arReqVO) throws Exception {

		int check = 0;
		if(null == arReqVO.getReqNoList() || arReqVO.getReqNoList().size() == 0){
			return -2;
		}
		List<String> reqNoList = arReqVO.getReqNoList();
		for(int i=0; i<reqNoList.size(); i++){
			check = ar02DAO.saveReqAssignCheck(reqNoList.get(i));
			if(check == 0){
				return -1;
			}
		}


		return check;
	}

	@Override
	public ArReqVO saveReqAssign(ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		List<EgovMap> uniqueCheckList =  ar02DAO.selectListUniqueItm(egovMap);
		if(uniqueCheckList.size() > 0){
			StringBuffer message = new StringBuffer();
			for(EgovMap map : uniqueCheckList){
				message.append(map.get("message")+"\n");
			}
			arReqVO.setMessage(message.toString());
			return arReqVO;
		}
		ar02DAO.updateReqAssign(egovMap);
		ar02DAO.updateReqSkilId(egovMap);
		ar02DAO.updateReqItmAllRstId(egovMap);
		arReqVO.setMessage("SUCESS");
		return arReqVO;
	}

	@Override
	public ArReqVO rceptCancle(ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		ar02DAO.resetItmLabDept(egovMap);
		ar01DAO.deleteReqLab(egovMap);
		ar01DAO.updateReqState(egovMap);
		arReqVO.setMessage("SUCESS");
		return arReqVO;
	}
}
