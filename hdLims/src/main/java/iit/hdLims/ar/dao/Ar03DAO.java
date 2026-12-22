package iit.hdLims.ar.dao;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar03DAO extends EgovAbstractMapper {


	/**
	 * @Method updateLabState
	 * @Date 2016. 5. 18.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 기책 확인
	 * @return void
	 */
	public void updateLabState(EgovMap egovMap) throws Exception {
		update("ar03.updateLabState", egovMap);
	}

	/**
	 * @Method updateLabExmntDate
	 * @Date 2016. 5. 18.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 마지막 기책 확인시 항목검토요청일시 수정
	 * @return void
	 */
	public void updateLabExmntDate(EgovMap egovMap) throws Exception {
		update("ar03.updateLabExmntDate", egovMap);
	}

	public String selectSkilState(EgovMap egovMap) throws Exception{
		return selectOne("ar03.selectLastSkilState", egovMap);
	}

	public void saveReqLabSkilDel(EgovMap egovMap) throws Exception{
		update("ar03.saveReqLabSkilDel", egovMap);
	}

}
