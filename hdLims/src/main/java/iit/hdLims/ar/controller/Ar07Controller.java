package iit.hdLims.ar.controller;

import iit.hdLims.ar.service.Ar07Service;
import iit.hdLims.ar.vo.Ar07VO;
import iit.hdLims.util.CommonUtil;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ar07Controller {
	
	@Autowired
	private Ar07Service ar07Service;
	/**
	 * 견적관리 화면 이동
	 * @return "/ar/ar07"
	 * @exception Exception
	 */
    @RequestMapping(value="ar/ar0701M.lims")
    public String ar07() throws Exception {
        return "/ar/ar0701M";
    }
    /**
	 * 업체관리 팝업
	 * @return "/ar/pop/ar0701P"
	 * @exception Exception
	 */
    @RequestMapping(value="ar/ar0701P.lims")
    public String ar0701P() throws Exception {
    	return "/ar/pop/ar0701P";
    }
    
    /**
	 * 업체 조회
	 *
	 * @param Ar07VO
	 * @return List<Ar07VO>
	 * @throws Exception
	 * @retrun List<Ar07VO>
	 */
	@RequestMapping("ar/selectEntpPop.lims")
	@ResponseBody
	public List<Ar07VO> selectEntpPop(HttpServletRequest request, Ar07VO ar07VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
		return ar07Service.selectEntpPop(egovMap);
	}
	
	 /**
		 * 견적정보 저장
		 *
		 * @param Ar07VO
		 * @return List<Ar07VO>
		 * @throws Exception
		 * @retrun List<Ar07VO>
		 */
		@RequestMapping(value="ar/estSave.lims", method=RequestMethod.POST)
		@ResponseBody
		public int estSave(HttpServletRequest request,@RequestBody Ar07VO ar07VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
			return ar07Service.estSave(egovMap);
		}
		
		 /**
		 * 견적정보 삭제
		 *
		 * @param Ar07VO
		 * @return List<Ar07VO>
		 * @throws Exception
		 * @retrun List<Ar07VO>
		 */
		@RequestMapping(value="ar/arEstDelete.lims", method=RequestMethod.POST)
		@ResponseBody
		public int arEstDelete(HttpServletRequest request,@RequestBody Ar07VO ar07VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
			return ar07Service.arEstDelete(egovMap);
		}
		
		/**
		 * 견적항목 목록 저장
		 *
		 * @param Ar07VO
		 * @return List<Ar07VO>
		 * @throws Exception
		 * @retrun List<Ar07VO>
		 */
		@RequestMapping(value="ar/estItemSave.lims", method=RequestMethod.POST)
		@ResponseBody
		public int estItemSave(HttpServletRequest request,@RequestBody Ar07VO ar07VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
			return ar07Service.estItemSave(egovMap);
		}
		
		/**
		 * 항목수수료 저장
		 *
		 * @param Ar07VO
		 * @return List<Ar07VO>
		 * @throws Exception
		 * @retrun List<Ar07VO>
		 */
		@RequestMapping(value="ar/estFeeSave.lims", method=RequestMethod.POST)
		@ResponseBody
		public int estFeeSave(HttpServletRequest request,@RequestBody Ar07VO ar07VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
			return ar07Service.estFeeSave(egovMap);
		}
		
		/**
		 * 견적목록 수정
		 *
		 * @param Ar07VO
		 * @return List<Ar07VO>
		 * @throws Exception
		 * @retrun List<Ar07VO>
		 */
		@RequestMapping(value="ar/estModify.lims", method=RequestMethod.POST)
		@ResponseBody
		public int estModify(HttpServletRequest request,@RequestBody Ar07VO ar07VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
			return ar07Service.estModify(egovMap);
		}
		
		/**
		 * 견적항목목록 수정
		 *
		 * @param Ar07VO
		 * @return List<Ar07VO>
		 * @throws Exception
		 * @retrun List<Ar07VO>
		 */
		@RequestMapping(value="ar/estItemModify.lims", method=RequestMethod.POST)
		@ResponseBody
		public int estItemModify(HttpServletRequest request,@RequestBody Ar07VO ar07VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
			return ar07Service.estItemModify(egovMap);
		}
		
		/**
		 * 견적항목수수료목록 수정
		 *
		 * @param Ar07VO
		 * @return List<Ar07VO>
		 * @throws Exception
		 * @retrun List<Ar07VO>
		 */
		@RequestMapping(value="ar/estFeeModify.lims", method=RequestMethod.POST)
		@ResponseBody
		public int estFeeModify(HttpServletRequest request,@RequestBody Ar07VO ar07VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
			return ar07Service.estFeeModify(egovMap);
		}
		
	 /**
	 * 견적목록 조회
	 *
	 * @param Ar07VO
	 * @return List<Ar07VO>
	 * @throws Exception
	 * @retrun List<Ar07VO>
	 */
	@RequestMapping("ar/estSelect.lims")
	@ResponseBody
	public List<Ar07VO> estSelect(HttpServletRequest request, Ar07VO ar07VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
		return ar07Service.estSelect(egovMap);
	}
	
	/**
	 * 견적항목목록 조회
	 *
	 * @param Ar07VO
	 * @return List<Ar07VO>
	 * @throws Exception
	 * @retrun List<Ar07VO>
	 */
	@RequestMapping(value="ar/selectestItem.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<Ar07VO> selectestItem(HttpServletRequest request,@RequestBody Ar07VO ar07VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
		return ar07Service.selectestItem(egovMap);
	}
	
	/**
	 * 항목수수료목록 조회
	 *
	 * @param Ar07VO
	 * @return List<Ar07VO>
	 * @throws Exception
	 * @retrun List<Ar07VO>
	 */
	@RequestMapping(value="ar/selectestFee.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<Ar07VO> selectestFee(HttpServletRequest request,@RequestBody Ar07VO ar07VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(ar07VO);
		return ar07Service.selectestFee(egovMap);
	}
}
