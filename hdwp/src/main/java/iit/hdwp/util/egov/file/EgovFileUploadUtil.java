package iit.hdwp.util.egov.file;

import java.io.File;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import iit.hdwp.sc.vo.Sc01ImgVO;
import iit.hdwp.util.egov.EgovWebUtil;

/**
 * @Class Name  : EgovFileUploadUtil.java
 * @Description : Spring 기반 File Upload 유틸리티
 * @Modification Information
 *
 *     수정일         수정자                   수정내용
 *     -------          --------        ---------------------------
 *   2009.08.26       한성곤                  최초 생성
 *
 * @author 공통컴포넌트 개발팀 한성곤
 * @since 2009.08.26
 * @version 1.0
 * @see
 */
public class EgovFileUploadUtil extends EgovFormBasedFileUtil {
	/**
	 * 파일을 Upload 처리한다.
	 *
	 * @param request
	 * @param where
	 * @param maxFileSize
	 * @return
	 * @throws Exception
	 */
	public static List<EgovFormBasedFileVO> uploadFiles(HttpServletRequest request, String where, String fileSe, long maxFileSize) throws Exception {
		List<EgovFormBasedFileVO> list = new ArrayList<EgovFormBasedFileVO>();

		MultipartHttpServletRequest mptRequest = (MultipartHttpServletRequest) request;
		Iterator<?> fileIter = mptRequest.getFileNames();

		while (fileIter.hasNext()) {
			MultipartFile mFile = mptRequest.getFile((String) fileIter.next());

			EgovFormBasedFileVO vo = new EgovFormBasedFileVO();

			String tmp = mFile.getOriginalFilename();

			if (tmp.lastIndexOf("\\") >= 0) {
				tmp = tmp.substring(tmp.lastIndexOf("\\") + 1);
			}

			vo.setFileNm(tmp);
			vo.setContentType(mFile.getContentType());
			vo.setServerSubPath(getTodayString()+SEPERATOR+fileSe);
			vo.setPhysicalName(getPhysicalFileName());
			vo.setSize(mFile.getSize());

			if (tmp.lastIndexOf(".") >= 0) {
				vo.setPhysicalName(vo.getPhysicalName()); // 2012.11 KISA 보안조치
			}

			if (mFile.getSize() > 0) {
				InputStream is = null;

				try {
					is = mFile.getInputStream();
					saveFile(is, new File(EgovWebUtil.filePathBlackList(where + SEPERATOR + vo.getServerSubPath() + SEPERATOR + vo.getPhysicalName())));
				} finally {
					if (is != null) {
						is.close();
					}
				}
				list.add(vo);
			}
		}

		return list;
	}
	/**
	 * 파일을 wizUpload 처리한다.
	 *
	 * @param request
	 * @param where
	 * @param maxFileSize
	 * @return
	 * @throws Exception
	 */
	public static Sc01ImgVO wizUploadFiles(Sc01ImgVO sc01ImgVO, String where, String fileSe, long maxFileSize) throws Exception {

		//org file name
		MultipartFile mFile = sc01ImgVO.getImgFile();
		String tmp = mFile.getOriginalFilename();

		if (tmp.lastIndexOf("\\") >= 0) {
			tmp = tmp.substring(tmp.lastIndexOf("\\") + 1);
		}

		sc01ImgVO.setFileNm(tmp);
		sc01ImgVO.setChekImgOgnFileNm(tmp);
		//String contentType = mFile.getContentType();
		sc01ImgVO.setChekImgPathNm(SEPERATOR + "hs" + SEPERATOR + "chk_data" + SEPERATOR + "img_file" + SEPERATOR);
		sc01ImgVO.setChekImgSaveFileNm(getPhysicalFileName());
		sc01ImgVO.setSize(mFile.getSize());

		if (tmp.lastIndexOf(".") >= 0) {
			String extension = tmp.substring(tmp.lastIndexOf("."));
			sc01ImgVO.setChekImgSaveFileNm(sc01ImgVO.getChekImgSaveFileNm() + extension); // 2012.11 KISA 보안조치
		}

		if (mFile.getSize() > 0) {
			InputStream is = null;
			try {
				is = mFile.getInputStream();
				saveFile(is, new File(EgovWebUtil.filePathBlackList(where + sc01ImgVO.getChekImgPathNm() + sc01ImgVO.getChekImgSaveFileNm())));
			} finally {
				if (is != null) {
					is.close();
				}
			}
		}

		return sc01ImgVO;
	}
}
