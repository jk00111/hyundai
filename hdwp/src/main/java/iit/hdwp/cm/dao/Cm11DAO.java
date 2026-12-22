package iit.hdwp.cm.dao;

import iit.hdwp.cm.vo.Cm11VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm11DAO extends EgovAbstractMapper {

	public List<Cm11VO> selectUserLabList(EgovMap map) throws Exception {
		return selectList("cm11.selectUserLabList", map);
	}

	public List<Cm11VO> selectUserLabList211(EgovMap map) throws Exception {
		return selectList("cm11.selectUserLabList211", map);
	}

	public List<Cm11VO> selectApprGroupCombo(EgovMap map) throws Exception {
		return selectList("cm11.selectApprGroupCombo", map);
	}

	public int apprGroupSave(EgovMap map) throws Exception {
		return insert("cm11.apprGroupSave", map);
	}

	public int deleteApprGroupUserList(EgovMap map) throws Exception {
		return delete("cm11.deleteApprGroupUserList", map);
	}

	public int insertApprGroupUserList(EgovMap map) throws Exception {
		return insert("cm11.insertApprGroupUserList", map);
	}

	public List<Cm11VO> selectApprGroupUserList(EgovMap map) throws Exception {
		return selectList("cm11.selectApprGroupUserList", map);
	}

	public List<Cm11VO> selectApprLineDtl(EgovMap map) throws Exception {
		return selectList("cm11.selectApprLineDtl", map);
	}

	public Object apprLineDtlSave(EgovMap map) throws Exception {
		EgovMap apprMap = CommonUtil.voToEgovMap(map.get("cm11VO"));
		//saveType 이 null이거나 noEdit인 경우에는 수정 안됨
		if(apprMap.get("saveType") == null || "noEdit".equals(apprMap.get("saveType")))
			return 0;

		//결재 라인은 insert인 경우와.. 결재 도중 update(상신 또는 반려일 경우)
		if((apprMap.get("apprId") == null || "".equals(apprMap.get("apprId")))) {
			if(!"noData".equals(apprMap.get("saveType")))
				insert("cm11.apprLineDtlSave", apprMap);
		} else {
			//기존데이터 삭제('N')후 저장
			apprLineDtlDelete(apprMap);
			if(!"noData".equals(apprMap.get("saveType"))) {
				apprMap.put("saveType", "update");
				//기본정보 업데이트(상신으로 변경, idx값 1로 변경)
				update("cm11.updateApprLine", apprMap);
				insert("cm11.apprLineDtlSave2", apprMap);
			}
		}
		return apprMap.get("apprId");
	}

	public int apprGroupDelete(EgovMap map) throws Exception {
		return delete("cm11.apprGroupDelete", map);
	}

	public int apprLineDtlDelete(EgovMap map) throws Exception {
		return delete("cm11.apprLineDtlDelete", map);
	}

	public int apprLineDtlAllDelete(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("apprId") == null || "".equals(map.get("apprId")))
			return value;
		value = apprLineDtlDelete(map);
		value = delete("cm11.apprLineDelete", map); //삭제되지 않음. 기록...
		return value;
	}

	public int apprLineDBDelete(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("apprId") == null || "".equals(map.get("apprId")))
			return value;
		value = delete("cm11.apprLineDtlAllDelete", map);
		value = delete("cm11.apprLineAllDelete", map); //삭제되지 않음. 기록...
		return value;
	}

	public int selectApprState(EgovMap map) throws Exception {
		return selectOne("cm11.selectApprState", map);
	}
}
