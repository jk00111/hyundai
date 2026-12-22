package iit.hdwp.cm.dao;

import iit.hdwp.cm.vo.Cm06VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm06DAO extends EgovAbstractMapper {

	public List<Cm06VO> selectSmsGroupCombo(EgovMap map) throws Exception {
		return selectList("cm06.selectSmsGroupCombo", map);
	}

	public int smsGroupSave(EgovMap map) throws Exception {
		return insert("cm06.smsGroupSave", map);
	}

	public int smsGroupDelete(EgovMap map) throws Exception {
		return delete("cm06.smsGroupDelete", map);
	}

	public int smsGroupUserDelete(EgovMap map) throws Exception {
		return delete("cm06.smsGroupUserDelete", map);
	}

	public int smsGroupUserSave(EgovMap map) throws Exception {
		return insert("cm06.smsGroupUserSave", map);
	}

	public List<Cm06VO> selectSmsGroupUserList(EgovMap map) throws Exception {
		return selectList("cm06.selectSmsGroupUserList", map);
	}

	public Object smsInfoSave(EgovMap map) throws Exception {
		//SMS 저장
		EgovMap smsMap = CommonUtil.voToEgovMap(map.get("cm06VO"));
		int value = 0;
		//smsMap.put("hSubject", map.get("subject")); //제목 복사 → 현대그린푸드로 통일
		//noData가 아니면
		//삭제 없음 → 데이터 쌓임
		if(smsMap.get("smsId") != null && !"".equals(smsMap.get("smsId"))) {
			if(!"noData".equals(smsMap.get("saveType"))) {
				//기본정보는 업데이트 → 업데이트 할만한 정보가 없음... 디테일로 정보들 대량이동
				//value = update("cm06.updateSmsInfo", smsMap);
				//디테일들은 insert
				value = insert("cm06.insertSmsInfoDtl", smsMap);
			}
		} else {
			if(!"noData".equals(smsMap.get("saveType")))
				value = insert("cm06.smsInfoSave", smsMap);
		}
		return smsMap.get("smsId");
	}

	public int smsInfoDelete(EgovMap smsMap) throws Exception {
		//1.smsInfoDtl DTL (예약발송건 삭제...)
		int value = 0;
		value = delete("cm06.deleteSmsInFoDtl", smsMap);
		//2.TB_SYSIM500I DEL  (예약발송건 삭제...)
		value += delete("cm06.deleteTbSysIm5001I", smsMap);
		return value;
	}

	public List<Cm06VO> selectsmsInfoUser(EgovMap map) throws Exception {
		return selectList("cm06.selectsmsInfoUser", map);
	}

	public EgovMap selectSmsInfo(EgovMap map) throws Exception {
		return selectOne("cm06.selectSmsInfo", map);
	}

	public int smsInfoAllDelete(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("smsId") == null || "".equals(map.get("smsId")))
			return value;
		value = smsInfoDelete(map);

		return value;
	}
}
