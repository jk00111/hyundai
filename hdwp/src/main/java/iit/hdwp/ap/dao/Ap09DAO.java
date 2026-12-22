package iit.hdwp.ap.dao;

import iit.hdwp.ap.vo.ApprVO;
import iit.hdwp.sc.dao.Sc01DAO;
import iit.hdwp.util.CommonUtil;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ap09DAO extends EgovAbstractMapper {

	@Autowired
	private Sc01DAO sc01DAO;

	/**
	 * 알람 Info
	 * */
	public String selectArrayAlertInfo(EgovMap map) throws Exception {
		return selectOne("ap09.selectArrayAlertInfo", map);
	}

	/**
	 * sms Info
	 * */
	public String selectArraySmsInfo(EgovMap map) throws Exception {
		return selectOne("ap09.selectArraySmsInfo", map);
	}

	/**
	 * appr Info
	 * */
	public List<ApprVO> selectApprInfo(EgovMap map) throws Exception {
		return selectList("ap09.selectApprInfo", map);
	}

	/**
	 * 결재 업데이트
	 * */
	public void saveApprState(EgovMap map) throws Exception {
		update("ap09.saveApprDtl",map);
		update("ap09.saveApprNextDtl",map);
		update("ap09.saveAppr",map);

		//체크리스트 일때..
		checkListUpdate(map);

	}

	public void checkListUpdate(EgovMap map) throws Exception{
		ApprVO apprVO = (ApprVO) CommonUtil.mapToObject(map, ApprVO.class);
		List<ApprVO> chkLst = new ArrayList<ApprVO>();

		//파라메터로 검색조건 추출
		if(apprVO.getList() != null && apprVO.getList().size() > 0){

			for(ApprVO vo : apprVO.getList()){
				if("SC01".equals(vo.getApprSe())){
					chkLst.add(vo);
				}
			}
		}

		List<EgovMap> checkList = new ArrayList<EgovMap>();

		//대상건중 마지막인 건들의 목록 반환
		if(chkLst.size() > 0){
			EgovMap param = new EgovMap();
			param.put("chkLst", chkLst);
			checkList = selectList("ap09.selectListChkLst", param);

			System.out.println(checkList);
			if(checkList.size() > 0) {
				EgovMap list = new EgovMap();
				list.put("list", checkList);
				list.put("userId", map.get("userId"));
				list.put("userNm", map.get("userNm"));
				//체크리스트 UPDATE → TB_HSCHK008D 'D' insert
				sc01DAO.insertTbHschk008DCompl(list);
			}
		}
	}
}
