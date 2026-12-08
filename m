Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752588;
	b=ISLUHln/5mA/N7xq5wxZAYqBDJVILT7nuA3jf2PaqhOPGmGuiRjTT2fN9YMi2e2q+FhM
	 Gl1tmHu+kxhIku/BKusOYtCpnrdrA2V0gkxgLY1fox/955OW7ZJYkQdtk5s5dsx9U0Vjy
	 9HzKvVrTTXocFEHJ+X6RHco/gHwBYZUPHUJI/6F+tK05xYh6DF9/0cGEqChW6vAErKD+I
	 KS1aYFuH4JH1ntg5ROmFmV7iGl85Lfw/vc71Dw0oKFwJMz8f6mImcD1bb13whqITFRuZz
	 QBx+55gmuEfqnnh1hkykUygzwb3lh3z7DreTFK8zriyaWU8S1dXpMndLPeVt987Iv7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Ut3IxaH4azgykQl7CHh9+N2McwUHtE8sm4IbvmkRheY=;
	b=AiEQh2nHeklMFwB1I8FeAxuU6pzHdj1BxTbd0Ca0Q8CHrGei2vJ9tGw0BYs9kuuq09Uz
	 ABvbnKvEV4T5YNmRA20mE7HOSNF1bV4jC+R40PmnHiE8bUtHpEXK+Un1HCTzqNE0V3JWc
	 dx9VQ0D3KIyomjXJoVO9KHc7T4nQ2VRmrI4PMXaRkr7DqY51j83izWSd8xOwi4RduksnS
	 afQRNQt8hCckTHj++zJqIdgmXcIXv/UpnIyA6jFl3xtdb8WQr0sTVeYM90mGWsmuLouua
	 FBVL55p0MdzFo7HqEx3++lYO0Xs+hhQ8sdAaK5F/jw2qmQ/ItiYZlyVKTAtwW2zzLGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xw7zAucd;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B77060A2633
	for <io-uring@vger.kernel.org>; Tue,  8 Dec 2026 17:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B77060A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xw7zAucd
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-843b6f8e2c7so122641a34.1
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 09:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752587; x=1797357387; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ut3IxaH4azgykQl7CHh9+N2McwUHtE8sm4IbvmkRheY=;
        b=xw7zAucdIBLgCNEK0ZiP2EXrxKq7LXci9ykqtwqMZi434BCnE50dYVOwh6apW+DKD2
         dFBzlDxmABo18dK/a5Ji3ASw2sXr9YaW+nDlCOrqb6MbJQv5nzDp8V01ctGQrhvWOZba
         xIVFA2yXOk7fBVbKIBeMapl3guOOv8eLwCIES0F/OE3si3GjnFtG5KKoq9qOlnE7zHDK
         Kh9l+ZKhUglnB3l1A/fGqrN7rFHE36Jkvj9u1iwSxi5tOW7pOT/F9yqQrPQEHiQF97Ri
         pyEtS9U5Dv9pCr8PPuQt5mORjXdvLVlh0aOB0odLJpEt0hNsfmZJ85CC4o+Oo2FkyAGa
         oVXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752587; x=1797357387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ut3IxaH4azgykQl7CHh9+N2McwUHtE8sm4IbvmkRheY=;
        b=Q5ON4x1cVqv5XA04tqcjzV4q6ucjfCO1eUAYggWq/jTpQBY9FsviizqS3dNKCuYg17
         VcTsKBSfSVbRwgU5mkIdtqAxPME5/gcFTtEDhKM0rmnZft1McaUp+DutbV0J1k2Z+NOa
         SLF4xMIx3kw3Ync94pC7rSlkOxi6HNrrj35JJZSJIuGtowsLkhe1LzFCDi+gGkea420z
         zm/Osn+HLqlqCFrGPdeKYp4FGR420IeWTseLTE3cuXAErP/5aQAVS3CCGYl0FJo0OPCr
         0B6oNdlFRdF3UymoghgjR28j/mrTI6o1JDkNjphRlPfJwaug+N+k9C+zTzJYCPTWq427
         9N1A==
X-Forwarded-Encrypted: i=1; AL+hErGuVQDzbphrNMDYiH4cyCAVtvOlYHX9uu8O4PyFAY/0Mmcc1c4PoIy7cjSbX5XNIgkH8avr7lTTsQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/W74ILDhF6KFxp3TQ6mLTV1Vs5IEGgWO06/V9b/lcAF8rOHQiF
	3BfHbt9PTc6TWqWkX0fvBIPGLtihPWs/tLNswaGE/nnalubOgyXnjPpQ
X-Gm-Gg: AZFdTZe188I8tLX462lQO6Zsi0EX2hb6fZ58innjqDvOS9KC1GkG4hDnAetLO7t9OqO
	SnjZbIhlVvKqhf4YU579qsKkiXKBw5LXZf7mBlM9hDFOfWZyDj6zRM7NHPxpgZ1Es8oxAIBttnI
	Av2YR87W2QPeHnU/upGLzSYopB7A3UL5KhKiKg76o5bayXzHPhemnBVvk/V9F3UXbrm3buZlLeM
	5BdGl/hGtYMkz7utzGoonJhYH1B1lO7nOv7hbCLL5OXVOqkLoLuPMS/H4NcVEHOp33SX6gCvN+8
	95v8ror5mtt5lOZA63106o4wb6Tv+sy6Fd1bR20DnvfHDuzCTyApd9TTAjKztIr2H8QrRhVDxyy
	Dgv/PyhED8qEGTPAcCIUC3wNoneUhmOMukpFigbQ9VoNJ4UBxsC6tuvMkS7ow3jfwqOMFPN0s0A
	M8t9aMjX+yWSgb/kNuk5H+lZ7S2DDwWhqQoWc4s9+KCiV4I6iunY9qxmne4vz5xrt9moSFkTH/q
	MFbCg9nCCL9kiqZ+hlquHW6oAGHAhghuW3UEZu9XmZjhUAykp21hY4JQdhAkygC7PkRKMxemICa
	UdWtGU5sjNDPvkR1UOqT7ncTLpSSmIIWW2kEF9o4vK7Lemb/hg4UgVeNUiBmGEgWAO7JKvDwggJ
	KoK4hG1tjLn+UosnavOgbbtUpxEZQoEitFIGfgzj6nhYsf37slAXxRIRcMmrh+AwliMssxyEe4g
	znA/NUb3uR6ZEb/tNn2PEJk5HkVZ26eqVh6Fg4H523+/NvlibBr3oCDhY=
X-Received: by 2002:a05:6830:2e06:b0:862:a48e:24db with SMTP id 46e09a7af769-8643c544448mr45389a34.18.1796752587136;
        Tue, 08 Dec 2026 09:56:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:13 -0700
Subject: [PATCH 7/7] serial: core: submit framed messages with io_uring
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-7-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allow the framed transmit operation to be submitted with
IORING_OP_URING_CMD. The command uses TIOCSERWRITEMSG as its cmd_op,
takes the same serial_ioc_message pointer in sqe->addr, and returns the
ioctl result through the CQE.

Reject unused SQE fields, apply TOSTOP job control on the nonblocking
issue, then return EAGAIN so that io_uring reissues the command from an
io-wq worker. The worker runs the ioctl path directly: it shares the
submitter's address space, and cancellation or ring teardown interrupts it
as a signal would. As with the ioctl, an interrupted message stops before
its next frame and reports the progress already made. The CQE carries
EINTR instead of a restart code.

As with IORING_OP_WRITE to a TTY, TOSTOP does not stop a request from a
background process group when it is forced into io-wq with IOSQE_ASYNC or
submitted through SQPOLL, because those threads block job-control signals.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/serial_core.c | 39 +++++++++++++++++++++++++++++++++++++++
 include/uapi/linux/serial.h      |  3 +++
 2 files changed, 42 insertions(+)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 3098a70855e7..1662da3032f1 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -17,6 +17,9 @@
 #include <linux/ctype.h>
 #include <linux/gpio/consumer.h>
 #include <linux/hrtimer.h>
+#ifdef CONFIG_IO_URING
+#include <linux/io_uring/cmd.h>
+#endif
 #include <linux/kernel.h>
 #include <linux/of.h>
 #include <linux/pm_runtime.h>
@@ -1628,6 +1631,39 @@ static int uart_write_framed_message(struct tty_struct *tty,
 	return ret;
 }
 
+#ifdef CONFIG_IO_URING
+static int uart_uring_cmd(struct tty_struct *tty, struct io_uring_cmd *cmd,
+			  unsigned int issue_flags)
+{
+	const struct io_uring_sqe *sqe = cmd->sqe;
+	int ret;
+
+	if (cmd->cmd_op != TIOCSERWRITEMSG)
+		return -EOPNOTSUPP;
+	if (READ_ONCE(sqe->ioprio) || READ_ONCE(sqe->__pad1) ||
+	    READ_ONCE(sqe->len) || READ_ONCE(sqe->uring_cmd_flags) ||
+	    READ_ONCE(sqe->buf_index) || READ_ONCE(sqe->file_index) ||
+	    READ_ONCE(sqe->addr3) || READ_ONCE(sqe->__pad2[0]))
+		return -EINVAL;
+
+	/*
+	 * Apply job control on the nonblocking issue, which normally runs in
+	 * the submitting task, then run the message from an io-wq worker.
+	 * Cancellation interrupts a running worker as a signal would.
+	 */
+	if (issue_flags & IO_URING_F_NONBLOCK) {
+		ret = L_TOSTOP(tty) ? tty_check_change(tty) : 0;
+		if (ret)
+			return ret == -ERESTARTSYS ? -EINTR : ret;
+		return -EAGAIN;
+	}
+
+	ret = uart_write_framed_message(tty,
+					u64_to_user_ptr(READ_ONCE(sqe->addr)));
+	return ret == -ERESTARTSYS ? -EINTR : ret;
+}
+#endif
+
 /**
  * uart_get_lsr_info - get line status register info
  * @tty: tty associated with the UART
@@ -3324,6 +3360,9 @@ static const struct tty_operations uart_ops = {
 	.chars_in_buffer= uart_chars_in_buffer,
 	.flush_buffer	= uart_flush_buffer,
 	.ioctl		= uart_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= uart_uring_cmd,
+#endif
 	.throttle	= uart_throttle,
 	.unthrottle	= uart_unthrottle,
 	.send_xchar	= uart_send_xchar,
diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
index d80260883d6e..3ddbca8c4887 100644
--- a/include/uapi/linux/serial.h
+++ b/include/uapi/linux/serial.h
@@ -194,6 +194,9 @@ struct serial_iso7816 {
  * interface guarantee that the frame can be queued to hardware without an
  * additional idle gap between its characters.  Timing values are in
  * nanoseconds.
+ *
+ * A message can also be submitted as an IORING_OP_URING_CMD with cmd_op
+ * TIOCSERWRITEMSG and addr pointing to its struct serial_ioc_message.
  */
 #define SERIAL_MSG_ABI_VERSION	1
 

-- 
2.53.0

